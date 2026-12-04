Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380353;
	b=jxP+vetpT+zMHTlInQnQxZ2FGuyslRkG28QCrsksYFWxpMy1BPj2ZIA7bMteIZ5ZeVj5
	 /SLfDmmBWxkILu2XaiZPW4gs0AC1+5JHXkIjSmWWqiUmZWwuZ1vnVWINOmTCeu7XetsP6
	 EahIXjDTL6ofGCnSP/ysxuGWIFT6LnJYTQPhPjTIXiFkhx5thPr9tlSMrP3ZWC/Brw5bV
	 Z95dbgR7+tiDD0dPca/r/C6McefSTA9XnFgIuMUTgceJBI1BcRBnGiyoJIzXsojvZdrDD
	 22Q2nTiQzi/N/nz1+UpOuh9oUy7LnkC9hBT0wd1wzXtVLPEINqOXnMUOTAVVMRtPAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0HgflfEp8z/h4cav8G/5/XkHysw2wLKZCeiUZnY3Ko=;
	b=z6M0FFJsdV6rhXzODi93PJMVZ5MbCrnTvwsFirBukQTqrLnIqnlXvstvA6r19dMYhWPw
	 8GruSrEZVBzjtQnlSG3gu7ynAwmBgD75PAUr24DzHVRlzm4l4hUgozB50JxBfAflya5Qo
	 1w2kb1nCRTH+Bm71Hq0pW70GgJ828ACZXQtABpw3d30gYmZZ+cZFa2Llc24jMmhvWPguM
	 WzZPASWctWPdFmO8rC69G3lXl5QX45a3Yb0XYKkUl6HoEZeYQTTTDPa38EoeXZXeBbCmG
	 MAnzMyh1L9fZ7Hq+C5qU4g8niiIavloeo/ybuJ22YW3HD9ibO1bYJv+od0eryXfQEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwuUVFwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FCF606A322;
	Fri,  4 Dec 2026 10:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZwuUVFwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5F21F00A1B;
	Fri,  4 Dec 2026 10:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380353;
	bh=e0HgflfEp8z/h4cav8G/5/XkHysw2wLKZCeiUZnY3Ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwuUVFwt1W+RVcr5hl0izg4I1jYqBFFCM43SN/aZDvmqV8m63leIzlaOp2LrIkXBL
	 WkxzkiOzOSOHAbSEV5PZOt6OOBH3iK61BdDjQQiIqUa4G9bk8ruP+w86VzOUXrAhJQ
	 l3mQMzsePVDvZyKMFSgqC2IuYKjpn2Xiuu6C0LEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 238/742] arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
Date: Fri,  4 Dec 2026 19:01:42 +0900
Message-ID: <20261204100641.390476705@linuxfoundation.org>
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

[ Upstream commit 0818ec0de18627ff7d2306e5c2843a0358960874 ]

Define a PSCI CPU suspend state and reference it from both STM32MP23
CPU power domains.

In OSI mode, PSCI power domains are initialized as off. The idle-state
allows the CPU power-domain governor to manage them, avoiding probe
stalls for devices that depend on the cluster power domain, including
SDMMC1.

Fixes: e9b03ef21386 ("arm64: dts: st: introduce stm32mp23 SoCs family")
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/all/20261030102907.1.I0ef2a7ac525ef18fa683368382d93e98cc36ee25@changeid/
Link: https://lore.kernel.org/r/20261119184209.v2.1.If2b6b99285c1e60ca11b6e7fccf7d9b130ca20dd@changeid
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/st/stm32mp231.dtsi | 14 ++++++++++++++
 arch/arm64/boot/dts/st/stm32mp233.dtsi |  1 +
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index 0eca3ca6a781a..ea4d230332d74 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -24,6 +24,19 @@ cpu0: cpu@0 {
 			power-domains = <&cpu0_pd>;
 			power-domain-names = "psci";
 		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep: cpu-sleep {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x00000002>;
+				local-timer-stop;
+				entry-latency-us = <150>;
+				exit-latency-us = <200>;
+				min-residency-us = <1000>;
+			};
+		};
 	};
 
 	arm-pmu {
@@ -123,6 +136,7 @@ psci {
 
 		cpu0_pd: power-domain-cpu0 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&cluster_pd>;
 		};
 
diff --git a/arch/arm64/boot/dts/st/stm32mp233.dtsi b/arch/arm64/boot/dts/st/stm32mp233.dtsi
index 78f4059fca5db..cebefd99906f6 100644
--- a/arch/arm64/boot/dts/st/stm32mp233.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp233.dtsi
@@ -26,6 +26,7 @@ arm-pmu {
 	psci {
 		cpu1_pd: power-domain-cpu1 {
 			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
 			power-domains = <&cluster_pd>;
 		};
 	};
-- 
2.53.0



