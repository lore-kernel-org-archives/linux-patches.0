Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433351;
	b=toUam3N+pZUdn9rgmtdJ6v+sv0VemKez2U6lgVGgi1rKAtZ3qLnbCgp6oN2ke7vgy+Hg
	 JwY/bVZyNSEK6EUqoBwBx+usBezVPLk91vkz5ggrFUbtpoPn1Mt3HTQqj2vJtEmjFB7Fa
	 ZOGzwoEcwNrnbJP1ZumlmhU3MBGcLlAoDPlOVrlXb5Fy+GF/JF0iVZQkxeShxKUvN9zOJ
	 Al0OmjMkyU7BtVK3932tTK3G4/zoQY8uy+UczpG5QjQhC6w4eueivhMxIjXtP0DZBFSLU
	 8qKRc4xux9S3JqtjM0UHh/UI190Sf7Plo7Fg0sC/9my8Za9hJ3YfjyG5EB5JDAHuTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UHx9XTpe78QbO0B67iNgw7knv0cAvwNUPMM79mF4t5Y=;
	b=qCKAmC2iG4GY7kGJkCxZ4uzyHgm4tS9dAKjZHACcSgjps69AKZU+8QSQCoA/Q1grNTS9
	 i0JW9NJrvyHwF9uSptyDpEbSHzoZfMAH+DeJKd2YthR7YzUp8fsGmKt62a6K7+ZsNAjUt
	 SNwB66sg6aDhhsCSRPPQcr09J2YJzXRQScNL6dHIw2ad/ng2WGJkSwtclxjhl32eHhiX0
	 wpL5oXZUPDwA1AIO1QeCBaS9HrolSjFDJhiFMdxTDREwQd8xPvjQ4UC7sfhirGwotrZgD
	 VjzviDDtenR7HmbO/S77+4HNz9cfYTxCAMLCucG17Q/4Ryq449K34Mgy6T3zmIFm7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1UDEYv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F27606A320;
	Wed, 16 Dec 2026 15:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1UDEYv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CEF1F00936;
	Wed, 16 Dec 2026 15:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433350;
	bh=UHx9XTpe78QbO0B67iNgw7knv0cAvwNUPMM79mF4t5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u1UDEYv9+eSerTvsQQ7HAw8OkKB6GI6/EW9sVGVeerkq8ZB50ajQ5+/FLkuPJvhFi
	 iRH1mPAsUr3W0pL3lgrZSo/g1of8BiMhQxDo/3ALkptfQ5zkC4rc3uOiT466Uvl6v8
	 MGbnjtnXq2pm5jCH1h5z763V/TjynjAroM8uub7s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joonhoe Kim <26rote@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0174/1124] pinctrl: qcom: kaanapali: add the I2C strong pull-up bit
Date: Wed, 16 Dec 2026 15:38:35 +0100
Message-ID: <20261216145346.917027506@linuxfoundation.org>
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

From: Joonhoe Kim <26rote@gmail.com>

[ Upstream commit 1df7f369075d7e8f7794981995a5103f1963bab7 ]

The Kaanapali TLMM has the I2C pull-up control in bit 13 of the pin
config register, like SM8550, SM8650 and X1E80100, but the driver does
not describe it, so "bias-pull-up = <2200>" cannot select the strong
pull-up.

The downstream kernel sets it on the camera CCI pins (config 0x2007).
On a Lenovo TB323FU tablet, with only the weak pull-up every CCI
transfer on the two sensor buses times out; with bit 13 set the sensors
answer and their chip IDs read correctly.

Fixes: 35ff9c6b318a ("pinctrl: qcom: add the tlmm driver for Kaanapali platforms")
Assisted-by: LLM
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
Link: https://patch.msgid.link/20261007124001.1724-1-26rote@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-kaanapali.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-kaanapali.c b/drivers/pinctrl/qcom/pinctrl-kaanapali.c
index b1644aca1197a..85ff2f165c004 100644
--- a/drivers/pinctrl/qcom/pinctrl-kaanapali.c
+++ b/drivers/pinctrl/qcom/pinctrl-kaanapali.c
@@ -37,6 +37,7 @@
 		.mux_bit = 2,			\
 		.pull_bit = 0,			\
 		.drv_bit = 6,			\
+		.i2c_pull_bit = 13,		\
 		.egpio_enable = 12,		\
 		.egpio_present = 11,		\
 		.oe_bit = 9,			\
-- 
2.53.0



