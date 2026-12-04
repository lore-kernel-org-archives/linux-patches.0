Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387588;
	b=PXreRnsmgIT0LpajMFP8KC6AglvC/fwOwoMllPNmtgSNUI92mgeUyK0paA29xbfPCRF3
	 /kehazY7HtB0IFBW076c0HwMxyObU0Ep8zQeljrtil0C2pLhobLOLAJVZ0thAP7+683BU
	 xPKCfMjrVr66V8iz+ns8qiBdjemupARc69BXO4VmVONlPz5FSZFLcQ6t/OE+9HgNn2fXr
	 YPZdxbUdhLP2s/G/2VMDG6eVL7GVohFZckYPqRs8G+lWc+FY61CZYjfCAEtu55VxERcMS
	 mDXxdYWmjr4aChPbRYBP0Gj214j3UEpjJAXXsef0GXSlaGyLvt4nIobG9yLQm72IKMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fOl30hRrIe65LEB6sBI8AFf89VQlYSN3NdKlQqe+ro=;
	b=RS42J4zHq0krXf6VYUCzHcmDH3mox9MRDIcIAUsTfIR2xJFX8SaeK2uQjYEjd6rNqGrw
	 bQtSnXcLw7jbYWy7EPboIpcxSa8apSIWSEMf16Git4OvKTNBQo1Npxz4xew5WQ9FyxzF5
	 IQISSQ1UE4xP85usEtf4aMLwm0oAv5iqPbEWps/Vc+R3Z9fABmzwmpP+moIuM0nM1qHEW
	 RVOx+7jEOoBmlGXixuyf4M3doGsMQxqwHEjiS/pRy65R2ymIcbGcaeUKViEoAu/4T05cj
	 0RichlycBWL2EmsrCx05+Qw7Z0RMBoQNm4VeUcVmlgpB/dyypLj6BFzXiW37vJhTJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egW3cgL8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BC0606A33D;
	Fri,  4 Dec 2026 12:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egW3cgL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89EA1F00897;
	Fri,  4 Dec 2026 12:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387588;
	bh=/fOl30hRrIe65LEB6sBI8AFf89VQlYSN3NdKlQqe+ro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=egW3cgL85KArrUsu1hFrh3CZz5UW2mZStPNTofVYkReqv7T+bjJ7ZQzIDo42t0cXg
	 An8ABR2+xXE7rafNy3SLE1qhRJjoatk9XbNq3/XyDNtNsq9p7tbzzE38YqdYdBeXro
	 Rz5C+oWkZRjlC1jyKiZ+2cd+eFiGqLzPS2C8u6qQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0306/1059] ARM: dts: qcom: msm8974: add MDSS reset
Date: Fri,  4 Dec 2026 18:57:17 +0900
Message-ID: <20261204100652.198594819@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit 542991a1d77e5fea5263c2406773a0cd09a8ec48 ]

Commit 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until
late_initcall_sync") kept power-domains on longer during boot which is
causing DSI clock to get stuck and fail to acquire its configuration on
DSI bringup. Follow the example of other platforms and add MDSS reset to
the display subsystem node, fixing DSI issues.

Fixes: 5a9fc531f6ec ("ARM: dts: msm8974: add display support")
Suggested-by: Stephan Gerhold <stephan.gerhold@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260810-msm8974-mmcc-fix-v2-1-5c787d79c0fa@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
[ sashal: Kept this tree's existing include list and appended the new mmcc reset include after it, with the file at its older non-qcom/ path and the mdss@ node name. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm/boot/dts/qcom-msm8974.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom-msm8974.dtsi
index 5ea45e486ed54..0f116dcbe3205 100644
--- a/arch/arm/boot/dts/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom-msm8974.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/reset/qcom,gcc-msm8974.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/reset/qcom,mmcc-msm8974.h>
 
 / {
 	#address-cells = <1>;
@@ -1508,6 +1509,8 @@ mdss: mdss@fd900000 {
 			interrupt-controller;
 			#interrupt-cells = <1>;
 
+			resets = <&mmcc MDSS_RESET>;
+
 			status = "disabled";
 
 			#address-cells = <1>;
-- 
2.53.0



