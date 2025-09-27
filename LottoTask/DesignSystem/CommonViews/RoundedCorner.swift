//
//  RoundedCorner.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import SwiftUI

public struct RoundedCorner: InsettableShape {
	private let corners: UIRectCorner
	private let radius: CGFloat
	private var insetAmount: CGFloat

	public init(corners: UIRectCorner, radius: CGFloat, insetAmount: CGFloat = 0) {
		self.corners = corners
		self.radius = radius
		self.insetAmount = insetAmount
	}

	public func path(in rect: CGRect) -> Path {
		let insetRect = rect.insetBy(dx: insetAmount, dy: insetAmount)
		let adjustedRadius = max(0, radius - insetAmount)
		let path = UIBezierPath(
			roundedRect: insetRect,
			byRoundingCorners: corners,
			cornerRadii: CGSize(width: adjustedRadius, height: adjustedRadius)
		)
		return Path(path.cgPath)
	}

	public func inset(by amount: CGFloat) -> some InsettableShape {
		var copy = self
		copy.insetAmount += amount
		return copy
	}
}
