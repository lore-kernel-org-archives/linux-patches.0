Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432922;
	b=NxwwbjQkqFwB9UJmmk85jjVr4TD2Adxyn8ZMJMvtboa0KXZUdQxs65o8fNQsAnmbV1WS
	 LAmXcONRw+xTefcgIxTtZ68BfTGP+d3LN5TEbKUZfma/g266eEtvVkOHevfBo2b4me+T4
	 D0Ig+tvwMbI8Pwq3/q92VYgPmQxMiGL3t2vrt6YAr9xUgEUFALK6WQO0qOAjXsNrEaUr5
	 ADSlSze+u+aPT5fimb2dCecIYGZsCb0+snnhAKiaiXa8v1ZzV+O/mKPzN6r/piV0BuD7J
	 iWcqH6Ucek8vIxmUVj7OWlTE1YxFrcVlY0qzGhH6E5NJ3hCeM5+1686hAM2VgesFtuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SNNiSA4xSTfQghKooTmZj1t02deiD6SLI1YUxhd8tGQ=;
	b=Q4HDGNFkG/QLDF+Y5QinI2tKSS4II4BNKwgqG6MGg/XmKeahboHAYY8tlaSGd8qz8cx0
	 CJn7ele0CH7G7F6LarqfEqbZ1EG6le+EMLYd8Em9SNSpRERzmYUXBR6yrJrfhDJnnRhBn
	 BYc1IIyhkuxR7F7ibs+x0JuwJWgS8piilEw3z93jRThC6z6qwSzJZSH9dPsg2j3RFuvBS
	 EtYvMHopIshR4t9qsy9IW40NW1BqHdEKNTo+HaFesfd1aCQG0DM6DKBkRWpZ+n88ZENUy
	 uSawyasc5TsnnRsHswukADFquEGG9EY1EEEvLyu2yNqpGst9wXKE1n+oZ8+DpsWE5eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3vAOlBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902D1606A31D;
	Wed, 16 Dec 2026 14:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3vAOlBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B781F00936;
	Wed, 16 Dec 2026 14:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432922;
	bh=SNNiSA4xSTfQghKooTmZj1t02deiD6SLI1YUxhd8tGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n3vAOlBBsbpRecEIu1hYf7gxYJaoLKe/qGdnHzpZdLReMMzMlvv6ofSUpXCCoSVxn
	 agcp2eEHakxAuy6jT4QYKjmhlK6qGnesJftvdq2+wHH8D6CX1z3PBTl0DYXeexJoSY
	 HvWEIOPzxLfcIHIL4hMX+r+x+7QVMjLsT1SccbWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mahima Bhattaram <mbhattar@qti.qualcomm.com>,
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0022/1124] arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp
Date: Wed, 16 Dec 2026 15:36:03 +0100
Message-ID: <20261216145343.260582925@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

[ Upstream commit 59cfafdd42611fe446c400e692814f8acaed8021 ]

The reg value of a compute-cb node must match the SID (the lower
nibble of its IOMMU stream ID) it is associated with. In the cdsp
fastrpc node, compute-cb@10, compute-cb@11 and compute-cb@12 were
mistakenly given reg values of 10, 11 and 12 instead of 0xc, 0xd and
0xe, which don't match their SIDs and leads to SMMU translation errors.
Fix the reg values, and rename the nodes accordingly.

Fixes: cd1d174c75f7 ("arm64: dts: qcom: glymur: Add ADSP and CDSP for Glymur SoC")
Co-developed-by: Mahima Bhattaram <mbhattar@qti.qualcomm.com>
Signed-off-by: Mahima Bhattaram <mbhattar@qti.qualcomm.com>
Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261016-glymur-dtfix-v5-2-f56a8b94b4a9@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 128739cf696fe..c52101558c1f3 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8140,9 +8140,9 @@ compute-cb@8 {
 
 					/* note: compute-cb@9 is secure */
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x240c 0x440>,
 							 <&apps_smmu 0x196c 0x0>,
@@ -8150,9 +8150,9 @@ compute-cb@10 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xd>;
 
 						iommus = <&apps_smmu 0x240d 0x440>,
 							 <&apps_smmu 0x196d 0x0>,
@@ -8160,9 +8160,9 @@ compute-cb@11 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xe>;
 
 						iommus = <&apps_smmu 0x240e 0x440>,
 							 <&apps_smmu 0x196e 0x0>,
-- 
2.53.0



