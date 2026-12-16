Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444808;
	b=hq19drIGPSnGldGzkVz2VaqCScQ+Pj8vt+oLAGRb4os49IxrE3xgRIFUmw+yquhFgut7
	 QGyHW4oBIHxJSxBDaE6QjDB4tvfHsMrZD4zHh9GsjTgbqYisoNSuBJzndzBcK8z20UftC
	 Askk+3dHCoT3mbjfRDULoWRcKuOuxOwJX6nkS+y8FANocAymh6/O94+F1/+x/7DaBbYxj
	 KZxwao4bBj2j6MYEFhmHDyypMC+oPb6oGtqq8kFuMiXNojpLcJILf57iHxLAgSbGIGq6m
	 57atVMrjELm6+mmdIBaRBGfp14r7FBZ4CoJ+psdwDXtmQ8JhcfTFbZk4lZ89gRcB9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N2BF8bItxrr6yN9nQZlKXvDydDM/Yd9stMdxzd7Nu6s=;
	b=CGzM6tUcrIH+rqxalY3EDg878ZEfyk01XhrtN2IvaKBYUFxilFB3adP9y0JYwxCpH79O
	 aYUbRqQN9QFyZpj+PP/GqDflvqxXT8XE+7uhG6jgtzjaovqk7+DNlDQTv8XIyH7m7GbAI
	 1x7lfs7jNTbzmWKsLOB6kzsFElRNDZz2uC5qEVPMVXZsYC1dpGAfVaKzG6NC0UUUAqdAU
	 vdaIjLiNCQUl8eSzgQjSy5bAmwnRrWTXZlbnWRiftF9ApeZcfAsUoTVQlly7n/GE0zoGW
	 RCrvL4+S2YicORHGEiCI1c2Hef0AIzb1bCVvH+JKfNOHVyCfpWwapuM5U6vKA30j2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DE/d/xsn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB59606A329;
	Wed, 16 Dec 2026 18:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DE/d/xsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7471F00936;
	Wed, 16 Dec 2026 18:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444808;
	bh=N2BF8bItxrr6yN9nQZlKXvDydDM/Yd9stMdxzd7Nu6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DE/d/xsnVITClyDYiycTf5Phj29PalEJGSGqei4KR3DmSNZwKLTgk4S9T293xiOAy
	 vP9hnvK7ZButMq+rpG6CRsLWBKCS1JrkCRcVNwYtVPF2lj3mXigd9AIjOrz/D24b4i
	 LiwMz0lMp2Ftq2/lSPtek+x3SM2tjYhgzbYmGqNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 237/540] ALSA: ice1712: Fix the card leak at probe error with the auto-cleanup
Date: Wed, 16 Dec 2026 15:48:14 +0100
Message-ID: <20261216145252.813756918@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Haotian Zhang <vulab@iscas.ac.cn>

commit d736eba9c453fedce664fdf592c8b71ecff1932b upstream.

snd_ice1712_probe() performs multiple initialization steps after
snd_card_new(), but directly returns on failures from later steps
without releasing the ALSA card, causing resource leaks when
probing fails.

Use snd_devm_card_new() together with scope-based cleanup
via __free(snd_card_unref), and clear the card pointer after
successful registration to keep it alive.

Fixes: ca642da4b33d ("ALSA: ice1712: Allocate resources with device-managed APIs")
Suggested-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Haotian Zhang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20260820014117.14044-1-vulab@iscas.ac.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ adapted to 6.1.y: use snd_card_free_on_error in the PCI probe wrapper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/ice1712/ice1712.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/sound/pci/ice1712/ice1712.c b/sound/pci/ice1712/ice1712.c
index ad21806591875..63494b1c032fc 100644
--- a/sound/pci/ice1712/ice1712.c
+++ b/sound/pci/ice1712/ice1712.c
@@ -2545,8 +2545,8 @@ static int snd_ice1712_create(struct snd_card *card,
 
 static struct snd_ice1712_card_info no_matched;
 
-static int snd_ice1712_probe(struct pci_dev *pci,
-			     const struct pci_device_id *pci_id)
+static int __snd_ice1712_probe(struct pci_dev *pci,
+			       const struct pci_device_id *pci_id)
 {
 	static int dev;
 	struct snd_card *card;
@@ -2561,8 +2561,8 @@ static int snd_ice1712_probe(struct pci_dev *pci,
 		return -ENOENT;
 	}
 
-	err = snd_card_new(&pci->dev, index[dev], id[dev], THIS_MODULE,
-			   sizeof(*ice), &card);
+	err = snd_devm_card_new(&pci->dev, index[dev], id[dev], THIS_MODULE,
+				sizeof(*ice), &card);
 	if (err < 0)
 		return err;
 	ice = card->private_data;
@@ -2670,6 +2670,12 @@ static int snd_ice1712_probe(struct pci_dev *pci,
 	return 0;
 }
 
+static int snd_ice1712_probe(struct pci_dev *pci,
+			     const struct pci_device_id *pci_id)
+{
+	return snd_card_free_on_error(&pci->dev, __snd_ice1712_probe(pci, pci_id));
+}
+
 #ifdef CONFIG_PM_SLEEP
 static int snd_ice1712_suspend(struct device *dev)
 {
-- 
2.53.0



