Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379922;
	b=EOurYaFe+pF0lADF++ciiIfwfjnGMn0gKRlmmL3CJ7EUmq2aSLqzsdKUybbAPAKrH4TC
	 1Hv/0t/Lb9LcI+JWEoHbN9/oz6w1riBL2qDwlD4QD3f+6aAmyujFlig+cfG/Lr1hqZUza
	 lZ9voYxsBe8ZwZdID1ujY7RmxWsIFvbHz8zc0/0dUyqBd4I5J16hr9IonJIkkmZsFNqeq
	 D59ooQ/0wH3nRnWq+4krtAz6NYcqWgx8tjTrlM04Lup+Iq6JHxoMU5TRRxrxpFi2bYi8j
	 Of14Uv/ptB6+ZBDcCbqykVljN6VKhPZBFIR9QZoSIMD7iGsIiJ1TyOxUzB1xLlN5mpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNeIMlTcALHetXxmo0XxN2Y/EFXSwo0M8TpwQIse5io=;
	b=MbHTjzkTMlv23KZ4OcPnasesIL8yJpeY2VvNVplz5qzMtKsTDrgm0cjUR1F5CCAc58b9
	 BGGb80J7JW61jIgDT3JV4kMKubBB7ifPYmXXNnMqWZWsX3mLFk7Px0U1YkztjH7cplPYx
	 1rOS9ar4JM7okIC/4KKz5WxFzi+pu2vom/tMrhle2gLzslNqwzeVM35TMHoJXGYUvacDm
	 aioLLd/2qgck7rHXLSvV7mYtkN/jID/547tnx/8mBEBcG8N8oDXNLhbTbRGA6gnwOGS5b
	 QuHeNSs2wP3dzbsY5HgRbSNGBFTuR3lSipyV7zuHjcIMqHgq1pcBk9dewFSmu57+++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V02tB+WB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526F1606A332;
	Fri,  4 Dec 2026 10:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V02tB+WB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC501F000C2;
	Fri,  4 Dec 2026 10:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379922;
	bh=hNeIMlTcALHetXxmo0XxN2Y/EFXSwo0M8TpwQIse5io=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V02tB+WBMUFo4cU2lNCJmG3QEZBjqNXj4KrwZNSAqNtj2fzfSRxnGpWqSVZUowkQu
	 Q7uBU7akMMMNP/En3zwkKl5mSaPVzaqqTGeMIkVmTH7YBvEsvXXNNx6aWHt9dPX2D9
	 lEOXzjIBqZhVhZbV7hbF9mymxGTkv1Nhsa7nqXH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liviu Dudau <liviu.dudau@arm.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 051/742] arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region size
Date: Fri,  4 Dec 2026 18:58:35 +0900
Message-ID: <20261204100636.431290929@linuxfoundation.org>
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

From: Rob Herring (Arm) <robh@kernel.org>

[ Upstream commit 5ac351938cae58c5cd1b356f9d0aae2e243c11ad ]

The Arm Corstone1000-A320 has a GICv4 which means the redistributor
region should be 4x256KB rather than 512KB. This issue didn't become
apparent as SMP was disabled as a work-around in early versions of the
FVP.

Fixes: 87599f1843d3 ("arm64: dts: arm/corstone1000: Add corstone-1000-a320")
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/20261005210506.2118052-2-robh@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/arm/corstone1000-a320.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/arm/corstone1000-a320.dtsi b/arch/arm64/boot/dts/arm/corstone1000-a320.dtsi
index f0937914350c5..f895a024fc920 100644
--- a/arch/arm64/boot/dts/arm/corstone1000-a320.dtsi
+++ b/arch/arm64/boot/dts/arm/corstone1000-a320.dtsi
@@ -73,7 +73,7 @@ gic: interrupt-controller@1c000000 {
 		#size-cells = <1>;
 		interrupt-controller;
 		reg = <0x1c000000 0x10000>,
-		      <0x1c040000 0x80000>;
+		      <0x1c040000 0x100000>;
 		interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
 	};
 
-- 
2.53.0



