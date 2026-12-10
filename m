Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910887;
	b=nYm0rgDCUmPYerqsvTbbpj1fJDnv2bovQXwXn9ZcgsydmwzIzZkSfmAiWNlBBM4YR8F7
	 deAP6te/NpxOrdG1tgJpxSOXr+HQDb9DUZ56SossPJcX4uFLNgTF0ngLGCFDL8eWJWrgk
	 YVon9fMXDh5c08b9D4KITkPK7clAiXUdwFeJNkaSf6eN+/eVhnP2QfxBVy2QkJP6Buy55
	 nRzLvEnMm8zoYlAKzvlSz1gIcP2KLoDqpaXJu4KRs1STfQyM3ai4lY9fXcUKROkg1H4t4
	 oAHM4Lv6Q/egGQOvsvjD0Zqg2yvmPXpSGYuVPlXv2CwV//FyB18Vwlqv1Ad9OA4iGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wDnQXk/QI89c2NInxI4vCrYPOkcjNlFFupf1nfglJ4s=;
	b=QD6xp+bRQT2ErqeNHbEOrod1jmSuvPzFP+volEL9bizo3lCCu/HWWXbP4qgr+X4SN2At
	 CbVIZA+3Ir2lD0FeI0SCBiRAddsEnacZdZLtIMBlWfPnAKE4u3V3/BJcKJWUyfuhrHAL3
	 ASPNJSQO2mYD3AFqCS7AZcDnkMhjep4OLiKV5Ux+eCpimPxXY/yehUG51zGd/8mlC1Cfr
	 E/xD8JC9T57Hkch/kFxmGPd0Lik0HV641vMt3ZhLk1n66hhB/8to4zpu1Lugqzx/phYv6
	 3gXq8fPUiwq4ZRQsietuYZpMKam8jl6vwqDCRbJ1yM003ylgtihsbArtSH8SWc2UMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KHxSZyef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977F6606A329;
	Thu, 10 Dec 2026 13:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KHxSZyef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E859F1F0092B;
	Thu, 10 Dec 2026 13:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910887;
	bh=wDnQXk/QI89c2NInxI4vCrYPOkcjNlFFupf1nfglJ4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KHxSZyefeZL5PWmqzemmgofkQ64hvH0My3CSciM8IlE2uanuiEvjxaMxRboBSDhmF
	 V+AhCyGqgbKM8DFhMmiLNP8djbQ2T2opQbNFaQpTYiSyM+7kAFGT4ClSKYSxOEXHn2
	 808ijL/x74gjbEDH+oN968ut7J2oxeeW+bAlLY3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 271/509] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
Date: Thu, 10 Dec 2026 14:36:58 +0100
Message-ID: <20261210134030.541016032@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

[ Upstream commit bace70c91d6c6015036c574841bc569a13861fcc ]

Arduino VENTUNO Q (Monza) uses a board-specific MAX98091 analog audio
topology that should not be tied to the generic "qcom,qcs8275-sndcard"
compatible shared by other QCS8275 boards such as Monaco EVK.

Add "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as fallback so
the Monza sound card can match its own board configuration while keeping
forward and backward Device Tree compatibility.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Link: https://patch.msgid.link/20261130012014.181326-2-gianfranco.mariotti94@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 1536fcd96d687..54168ef67d4b2 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: arduino,monza-sndcard
+          - const: qcom,qcs8275-sndcard
       - items:
           - enum:
               - lenovo,yoga-c630-sndcard
-- 
2.53.0



