Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445515;
	b=iNZUW8VlsAHLhxDm421NPxQCtzUoN8c7+Qm8bAttlKWcumHgbX5+2xBLiIwonoMi+eny
	 /wcTH+JIHVZBl8PJXtc8FZCB35qXvoEPG2B1QoN7WLKKykSgSAoPHIAlfDiB7dwHsFaRb
	 VZHgyQMHhBLC1Kjg/rpIhuZT28UX8Kn7L1Y5dAhL4qo6PrFp3rcSfVq1D0UBdcigebqK4
	 tnqGl5JS2O5ZvZQSdfHtQXhmI/T4Dd6CQZBbn46CObhP23V2RyzLGwfa2sweRwZTtEy52
	 y9XKFrNO4Bd9wp8H9fdt/Xpj96mbOCFJQ6clN34diisjvdLA8kkmpTmqyuNLObmYvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zDiPi91ziKwXeYiXQ91QkTwuVgb2tVJ+UjfQewmQccc=;
	b=LM5etxgdBTCrKZMWMXBjBiSe7BSEktAEM6eC2ZvfaBEMHj612/2RDahu/uDxznseQ5eC
	 uRS9tLWHzCqEV/TKjyWVJZ5DDRu9Sx0qPpkOW/XcHqXsCPPVWGzylCo2ubaJHe13EJ/WG
	 EKv4P4g8Qj5Z2aN3wqjyEz4cEaeKkIxTiRiff+HhpMmQOCT7rT5ql913dqcQOTcy6cGOd
	 e0ECssJHDcTxqIXr6dggQ0+AywtP/4rvM9SS0EDQf4JCUZ5/ngEXJSUMgDAkRYCpv+d3R
	 fbHISZUIeN+IZ9oJHYOFaogJFV1mzC/hkYMIvQXYIs04RhUA9LA5IMLS5aRsJf5E0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SdNKQC1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C76606A31D;
	Wed, 16 Dec 2026 18:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SdNKQC1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6C91F00936;
	Wed, 16 Dec 2026 18:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445515;
	bh=zDiPi91ziKwXeYiXQ91QkTwuVgb2tVJ+UjfQewmQccc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SdNKQC1L10aAeypC4HPVkGivUIOM9Zsne7v8a4RlLIm3p1wA9YytPuqZOMptACThS
	 VfehcyQ1bJCgOPaSbInlvwKscx0i9ItnjMOmcFXYsEt04nnw2cupNk0bm6LOpa5Rhk
	 mP0AvisDDXVvQUymK6jOKO2Dz1Pz/Fl0Kk6bKlFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 487/540] Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
Date: Wed, 16 Dec 2026 15:52:24 +0100
Message-ID: <20261216145259.682251129@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 19ac3e9cc71193de1036320cb2f6daaeb2feb905 upstream.

When XenStore disables either the pointer or keyboard device,
xenkbd_probe() leaves info->ptr or info->kbd as NULL.
xenkbd_handle_key_event() dereferences info->ptr->keybit and
info->kbd->keybit before checking whether those pointers are valid,
causing a NULL pointer dereference in interrupt context on key events.

Check info->ptr and info->kbd before testing their keybit masks and
remove the unreachable NULL check below.

Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127201050.3532488-7-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/xen-kbdfront.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

--- a/drivers/input/misc/xen-kbdfront.c
+++ b/drivers/input/misc/xen-kbdfront.c
@@ -98,9 +98,9 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (test_bit(keycode, info->ptr->keybit)) {
+	if (info->ptr && test_bit(keycode, info->ptr->keybit)) {
 		dev = info->ptr;
-	} else if (test_bit(keycode, info->kbd->keybit)) {
+	} else if (info->kbd && test_bit(keycode, info->kbd->keybit)) {
 		dev = info->kbd;
 		if (value && test_bit(keycode, info->kbd->key))
 			value = 2; /* Mark as autorepeat */
@@ -109,9 +109,6 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (unlikely(!dev))
-		return;
-
 	input_event(dev, EV_KEY, keycode, value);
 	input_sync(dev);
 }


