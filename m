Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910748;
	b=rm+9isD3qzC2BgOKQgTNgChy5XHal2zF4Y76bsjxEOPs3/vUlf9y4jYHXilkGMVHtefk
	 vylgOarTpT4pVO+RKUyYorBBiTOHzEzgaW5kNYOdelD0NJn8b00J5rG5AUSPfZXpscMLu
	 DuqwAzflXomLOka8ch0vHzpHJOFrHghEHohHyxpDoq3fnUpPJ4BDSvlcuMGTdkwm2NM8D
	 lmvzv0A95It9vKeRbB6n5nStgQpgjbWSIdhTEkUHrWoPEPW7z5rVQ84qhbLyViO5cTU4C
	 2ftB8cqLV9grFVk44jgQedCeW8QswiAF3KybpXTM2zl29NJpTAv8X8R8/hS94GT880w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=srOncSQiNdzEdq02XwUV5BwL7b7QEvE2AEjJM1VpcMU=;
	b=vUy366tFLAXT4xoWC+CVyrEoWLwb0o1uPZ8n1RbtVjXvAWvm4zd5XlDlvaylTf3jeSXG
	 KWxXRDhTtOhSLEc35g3n+Kj0mYwElRjl80RsWiQxmY2wRh7KDFtNVGVa/3NT89gkWqRb1
	 GmJNOot9v+4gxRfz6MpIB/XeuqNE2iLw4PflLjt75VLJx5pr9O0fVrv0joWcxxZYJZeWu
	 h+ALkamYsnhX/waeiqjRbwTRPbH11VOjmKQ8MwHNNVXXRYmVx7/ZbxZztc0KmRssLLpfc
	 5uqFYuRlukR2an99+aPAq5kSKj/ydBZgjtXEmXySSbLq5ZGqkwXmnNMjhv9415sG39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="trXyE/Pf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DDC606A31A;
	Thu, 10 Dec 2026 13:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trXyE/Pf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FBD61F0092B;
	Thu, 10 Dec 2026 13:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910748;
	bh=srOncSQiNdzEdq02XwUV5BwL7b7QEvE2AEjJM1VpcMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=trXyE/Pf8RIuKlXPxMN35nEmOB3/Kf09LbSgu8DJ2plLGaQTAwzmtLJ1u/Cp2gggr
	 CmCmgjOJ8mW24RQvamYDHBZepuf++2GBhTbvFqOm7MUXQyN7pgkShlJNg/CYIdQBp0
	 gnvNjOGnjX/LzuQ6yKx5cvJugsqj+THe29576onU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 223/509] pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:10 +0100
Message-ID: <20261210134029.283807223@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 0c77a239ed4f8853901d6627aa479ab52633b760 ]

The egpio function in the sm8250 driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: b39e9199fbe1 ("pinctrl: qcom: sm8250: Add egpio support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-1-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-sm8250.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-sm8250.c b/drivers/pinctrl/qcom/pinctrl-sm8250.c
index abf5f68ef62f5..8791b4f0dde41 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8250.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8250.c
@@ -1026,7 +1026,7 @@ static const struct pinfunction sm8250_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi3),
 	MSM_PIN_FUNCTION(dp_hot),
 	MSM_PIN_FUNCTION(dp_lcd),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



