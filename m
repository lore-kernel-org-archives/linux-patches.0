Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387583;
	b=CTHWiSILgu3JPGexC5F+szPObUznBes77bZrqbJGVMLAeaovyJPJfZGnL1VU+5HV5Tzj
	 ifFsIQDHR8bvCV9NJXKkU9kSTX07hvrnMXqn6oYX7cCJs012crvXzhPCbkWd4xZz8G5pP
	 2yzQCtPn6vsMObAudc6zrUo0VIqZOtfbAYdvAjNSOJ6tFPhaP4i9ldCUbF2TQOC4MH31d
	 dIAxPx8JwIwh3/CnxK2xtJsKTBRRljEG8eNtylvKsVwa9GcsXs2xjr7La9WLeK5NuCrSY
	 KuNhg9ocXx/he73B7Q4bnDijl3IfO5bJ1coTBwP41chrosxGZCjshdgQ3tYviGUswNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bjbHUZ2uJjX6lw6Oxla8vzvpcvCwJSVNEjaF0qwaYPA=;
	b=bGrfitSGxhRkGR5+/hq6LBVbz1NdlWU+n8GyH47Axundo7OvV05EedPNXs9sS5ao+CxX
	 qAQu+35QEF066mS7xQ7tjr/h1B2N8z/m3JsBSppHxc3m4l+9+BbtvbAWqDVdHZkTlp464
	 h9ShkRFnJj8A1EGdqRm6gHl5cFqRnQ9a3vQQs8Up1jFg9qUoJi2ssMwYmWCdy6JAHyL2U
	 KdPKlKjVIsEKrxeSoDEWUeuLUJia0A9MM1mPmZPxSAKZSy0hS8YfTkT6j2Tuv9mGnxPgo
	 9JOhGanS4LthlE5pK2yNQCkOfGVoKPTyMQzXo3bfeMLmzhIPqA/HTYXTEPHCsseIG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kN7B3o0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B557E606A322;
	Fri,  4 Dec 2026 12:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kN7B3o0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318F91F000C2;
	Fri,  4 Dec 2026 12:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387583;
	bh=bjbHUZ2uJjX6lw6Oxla8vzvpcvCwJSVNEjaF0qwaYPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kN7B3o0IYhWGBF79GeSQ0qWPBEDA8jD2j1Akm1AeuU1GH2fOsR/gTEzeQ414WCy5O
	 LXJcE7piWQ59TX/lvA6wwx5lkZLRFtMg6ekm+TKuqIkYun3+OLJPRbcI9/N/igGuxs
	 By/D2ZaSciWZH8Pi3JN/hyZJXgPkKdSzMNxqKhZw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Sajna <sajattack@postmarketos.org>,
	David Heidelberg <david@ixit.cz>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0304/1059] arm64: dts: qcom: sdm845-lg: fix sdcard pinctrl nodes
Date: Fri,  4 Dec 2026 18:57:15 +0900
Message-ID: <20261204100652.149352969@linuxfoundation.org>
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

From: Paul Sajna <sajattack@postmarketos.org>

[ Upstream commit e57d572ed779eb53e7eb5b8f9546731eff21bc93 ]

sdcard was previously rather unreliable during boot on sdm845-lg-judyln

Identified and applied correct settings from downstream lineageos kernel.

Verified card was properly detected over 5 reboots with rootfs on sdcard.

Refer to downstream: https://github.com/LineageOS/android_kernel_lge_sdm845/blob/efa8458f79dffeb380d43b38b9403407f87d9f05/arch/arm64/boot/dts/qcom/sdm845-pinctrl.dtsi#L148-L303

Fixes: 28ae8aa3923c ("arm64: dts: qcom: add device tree for LG G7 and LG V35")
Signed-off-by: Paul Sajna <sajattack@postmarketos.org>
Reviewed-by: David Heidelberg <david@ixit.cz>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260802-judyln-sdcard-fix-v1-1-b3477cfc42cc@postmarketos.org
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
[ sashal: Adapted the changes to the older nested pinconf/pinmux pinctrl node style in this tree instead of the flat -state style used upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
index 84a6438cedfd4..c0b38cac1b615 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
@@ -557,14 +557,6 @@ sdc2_clk: sdc2-clk {
 		pinconf {
 			pins = "sdc2_clk";
 			bias-disable;
-
-			/*
-			 * It seems that mmc_test reports errors if drive
-			 * strength is not 16 on clk, cmd, and data pins.
-			 *
-			 * TODO: copy-pasted from mtp, try other values
-			 * on these devices.
-			 */
 			drive-strength = <16>;
 		};
 	};
@@ -573,7 +565,7 @@ sdc2_cmd: sdc2-cmd {
 		pinconf {
 			pins = "sdc2_cmd";
 			bias-pull-up;
-			drive-strength = <16>;
+			drive-strength = <10>;
 		};
 	};
 
@@ -581,7 +573,7 @@ sdc2_data: sdc2-data {
 		pinconf {
 			pins = "sdc2_data";
 			bias-pull-up;
-			drive-strength = <16>;
+			drive-strength = <10>;
 		};
 	};
 
@@ -594,6 +586,7 @@ pinmux {
 		pinconf {
 			pins = "gpio126";
 			bias-pull-up;
+			drive-strength = <2>;
 		};
 	};
 };
-- 
2.53.0



