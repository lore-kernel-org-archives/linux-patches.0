Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380356;
	b=0HXohj6ZykHe1fEr+DD6/O/UaPkiFeAZYWqWZZQ5yxyG6sKBmXiWfIwjMvBWPdVNYPhA
	 kyT/oOemQIoDQaLtCmXBhUrH3SApnGrH7lE97euy5HmpkXWagwcYGLF/oQFT0xAmv+mnH
	 KdFdbSH19HbTbhWI/y61izd8aV+V+7hRl8iCcZILp44u/3t+8u+pdChmDhAcaL45ZsuJc
	 +H8KRpIL89Y+7IbPgEITrHVK56kXezqnwDmzl76hhrfYCQGscwlIYEUT6cqk6UbiBYpM3
	 xUOH8jAex4GvkxBL46DAM+Z/uid+abCRpq2VZr5LRcX9+l4YSRYKWy/IJOAcsZpqfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4MdHVu4VPpr8TY5krQa+Ai7GNXszCwKtIQvLix9YL1s=;
	b=vLAMJpl6JHOFQL3wbdr0/QPrIXfDaeCHgIDhYKIrbnz0MI1Kh/SKHS5dlLCRgaa4ccAn
	 kSI8r4zSUC/XEVhjgg1Ls8U+CZ8VhxUCgqnYZ/1vNeZFqa+Ogr+QYG/8oSaen+Md1TWVw
	 aPg5HMGjZ6CEenqyhIIJirbb/pPXp+ZZJBPLZLKPuonJ0mGw21ncxjQCA5EI5WyfyEifV
	 5PF2oUihgkxhv/nsWFlbLgOsz1e+VBZhkWgSu9BkkEl+IsUyW3vkUBT8M7+qYdkNcixh6
	 nqYZ4ymO4oNFIbY/L6ya96IaOMbkez+XrG1Dz4oYrPsQYgzSC+Z422PlaD9Qhe3OgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SRFVzd7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE59606A322;
	Fri,  4 Dec 2026 10:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SRFVzd7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DC81F00A17;
	Fri,  4 Dec 2026 10:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380355;
	bh=4MdHVu4VPpr8TY5krQa+Ai7GNXszCwKtIQvLix9YL1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SRFVzd7cY8E93RFqzHTejV6gHGGlBs9YxdpdW4GGcTrE8N6NjSVWoA7THD2TLhUCl
	 E8U6O9fpkSSxaZCbtv10dy8yfFs9DtdcJ3oxqmd1WVan/Tkc+FD1/ytQfylkJMMPUc
	 f3PSLzktZVvuuGbzUxHiv47uWdM8OuQ/FElpnaHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 239/742] arm64: dts: st: mark STM32MP23 timer as stopping in suspend
Date: Fri,  4 Dec 2026 19:01:43 +0900
Message-ID: <20261204100641.415406938@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Patrick Delaunay <patrick.delaunay@foss.st.com>

[ Upstream commit 9eb9bea92c7ea2a8886eeab01cdfe4365bee0328 ]

The generic ARM timer, based on STGEN, stops ticking in low-power
states such as Stop1. Replace the always-on property with
arm,no-tick-in-suspend in the STM32MP23 timer node, matching the
STM32MP25 configuration.

Fixes: e9b03ef21386 ("arm64: dts: st: introduce stm32mp23 SoCs family")
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/20261030102907.1.I0ef2a7ac525ef18fa683368382d93e98cc36ee25@changeid
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/st/stm32mp231.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index ea4d230332d74..457639fcc3e7e 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -157,7 +157,7 @@ timer {
 			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
 			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>,
 			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>;
-		always-on;
+		arm,no-tick-in-suspend;
 	};
 
 	soc@0 {
-- 
2.53.0



