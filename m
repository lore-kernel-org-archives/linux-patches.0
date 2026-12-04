Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384832;
	b=WS0paJx/ZAglXsRaRaZ4wHRxxMh8zNHngo9xNX3G0v9ph1Y+q9//6wFjxWO7oZarwKfM
	 MBFa59fGPuPj0ZCAh43t1faocOu6CAq4AOyhNqL0pb855CyG8GXfKXsFH0xbZhk+m7rz0
	 h9JedKLb3xfk7LlprgThpzqPB3MfjjwpsobM8euIRXSymPd5KvRm3sqydpRENl4/hD2DW
	 /3vxrhhkhkIHlYNG05ldKCkUs9wwofqPeVw53lNxgYTYaNRtJG0TQzkI1qJXXTyaZKCX2
	 oCyukKrWLUNbK+FtqPh04Dotnl62y1S8HUf79dQsLZi0JvL5mBK+N2zX4hW/BUt1yBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bMPDi1v4rxpZYZ7LH65FF2iJBP2V51UBf5PD+jlRo64=;
	b=mDW1lzoU8Bv8TVP5QOisIjriZMvz/KKI5pR+H7BlzHOy382EbO7cwio/UCZoApihaWhe
	 OnwRSKhGCe/zJuxqFDTX6FW/6kpfwCKLcmqQdWer0HB2FLjjN97v5HYMTFAI0APirP/XC
	 sivvvfBTQRr/qWfEHHpPkbBRQ232xzUgdMN58u/wu2KvwAcKXcXDJAG2x6AOj96qES+HV
	 Ao70US+lscJbB5ZgdTjQ5vEIdgtMNuw+LzSPssvS0ZC9dBpR6hRdD7FE92NgJX61zsIh0
	 W6fPkaGYp3tVNUnsWfwN88sixPcFHcOjjLmM6oGk3zj89s2aOzE2B9xHVrAOvumlzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9q3IAi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8941F606A322;
	Fri,  4 Dec 2026 11:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9q3IAi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F165F1F000C2;
	Fri,  4 Dec 2026 11:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384832;
	bh=bMPDi1v4rxpZYZ7LH65FF2iJBP2V51UBf5PD+jlRo64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b9q3IAi+30VDDAi4KSuVjpqiIN7MiMiyeEC2sh1EFL4xCn/IV0BYhs27Kco2gxTHp
	 J08GAZiZqPIv2Y43xzmA7N6NumBLZJ3WAxkGROKIH19YQnA8xFKEKkoUvZ+2cJlQ+3
	 VEFnrHuB+sDHjdaGyiYRbXBfYBPJiCP5GmFhZLfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Weiss <luca.weiss@fairphone.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0312/1167] arm64: dts: qcom: sm7225-fairphone-fp4: Disable PMK8350 PON
Date: Fri,  4 Dec 2026 18:55:39 +0900
Message-ID: <20261204100710.144904898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luca Weiss <luca.weiss@fairphone.com>

[ Upstream commit 5c088a33e3a9bb236c475b7230df275fc1e51eda ]

Two PMICs on this phone have a PON block, the PM6350 and PMK8350. Only
one should be enabled at one time, so disable PMK8350 PON and keep the
PM6350 PON.

Fixes: 582e7c1026fa ("arm64: dts: qcom: sm7225-fairphone-fp4: Add pmk8350 PMIC")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20260901-fp4-pmk8350-pon-v1-1-e05937e9c860@fairphone.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
[ sashal: Added the &pmk8350_pon disable override by hand before &pmk8350_rtc, since the board file here lacks the upstream USB, PM8008 and thermal context lines. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 2c6f37864a5de..fccbb05efb1f7 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -511,6 +511,10 @@ conn-therm@1 {
 	};
 };
 
+&pmk8350_pon {
+	status = "disabled";
+};
+
 &pmk8350_rtc {
 	status = "okay";
 };
-- 
2.53.0



