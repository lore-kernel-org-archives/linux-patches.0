Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868534;
	b=p4rzlsYhTkN2X5MAXjOswFjBieZEMvfJqcGcujv17vyB2oQyWP8JMSX+WQeHjAaHWvUa
	 S6QLKkqd8339cEf5WThiKul6bZu4Gd47ZrEIRNuKv2mrBKnHQfRJzUVX2RxgcVwN3dOQH
	 eGmAtbL7KE9D74nAjOl65/+xwloSvVOrPphTXId/bfvWqc81koSA89b0K0C02r26wKpc/
	 /m3uWi6EQJQVX0MMY/MFAnIBNuqqj9Kx28Y9KyVia7js93IX4tY1oGePdCRa+RPmQOlH6
	 fPXyoxucAL/gp4nvUlev5+xAHVjtcw4cpba9AprFFHmcwkduXnBlhyGjAkaEc/NIMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GP6E/bWbdu0x6bSulYjUhsy9af79fD+clYEgzrpdsqE=;
	b=usKkh53MPe0OcNgIxH/LR1kdFcgAFP9piI2mgSvh/RiSt8IitIjXCo9iYHYYG+H14bsq
	 B0fBSqtMPj4jvUS6Ho+M/612vYdfZNW+tc88E7JRekL1taCK5Bem5kF2xxiWnt29v3d2w
	 bpQRNlgXPNILbX9CISmbJmAiwEQEkMPlfBxUZU6V3iPfKDWo4nawpYiXXBISBy/N+g6Ra
	 P10ZF45+/lqHB+lj9EnnWh6t3z+eQ5J2uY0eeHCF5pKG44nN+Qg9GSs7X/i/WBHrFd7au
	 a0ssjCL7vL6n4LmOz7GnxY+FEgSnHwdmiCaWIXhmmL5ewDl5lbgzmWmA3wRaoTB4xCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gl8oX9Gx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CC4606A333;
	Mon, 21 Dec 2026 15:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gl8oX9Gx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4280E1F000D9;
	Mon, 21 Dec 2026 15:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868533;
	bh=GP6E/bWbdu0x6bSulYjUhsy9af79fD+clYEgzrpdsqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gl8oX9Gx+ij48mXWYZqFba0IxOF7rEC3+lBHvHu2eCLc04ILXSN/BalbdFbLFwHwx
	 FkUzOVD7lANcsamA8vgDA4TsdORl63OM/Uk4R4hvYW0rAW9dpxTftczyFJwVvFHex8
	 9WPk+xiZYbLsl2yx8EsDeQiOqP4QTw4lDS4f2p28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 036/359] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Mon, 21 Dec 2026 16:48:56 +0100
Message-ID: <20261221155106.852575323@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 05a86b7a2153f94da495e48f5c57fa67c8a0039a upstream.

davinci_gpio_probe() validates nirq against MAX_INT_PER_BANK (32) but
never bounds ngpio against MAX_REGS_BANKS (5, supporting at most 160
GPIOs).  A larger ti,ngpio value causes out-of-bounds reads past
offset_array[] and out-of-bounds writes past chips->regs[] and
chips->context[].

Reject ngpio values greater than MAX_REGS_BANKS * 32 with -EINVAL and
size offset_array with MAX_REGS_BANKS.

Fixes: 8f7cf8c65746 ("gpio: davinci: Remove gpio2regs function")
Closes: https://sashiko.dev/#/bug/linux-59cf1b6f-2241-467c-a82a-93a3d1bf5d16
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-2-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-davinci.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -43,7 +43,9 @@ typedef struct irq_chip *(*gpio_get_irq_
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -179,6 +181,8 @@ static int davinci_gpio_probe(struct pla
 		return dev_err_probe(dev, ret, "Failed to get the number of GPIOs\n");
 	if (ngpio == 0)
 		return dev_err_probe(dev, -EINVAL, "How many GPIOs?\n");
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of


