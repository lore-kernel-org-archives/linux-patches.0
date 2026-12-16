Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439587;
	b=Jy7B2EaFzUsufuhtb4KKFpsrAEfplsqb8uzOTbtyta7LVXMdPmXzO3Cjg3SGF1fbWjEI
	 /UrEzFrxoG926Qb64PO7WGNlT3TVmcED6C37zusWQJEL5GSF5htA6u+hYFrx1x9RyFKEU
	 7ur30H2S05AQJZcOjX/eQJdUk29H4jECIB9t7Bt+IYjFanRXOouAbsZTMYzwFVnvTIWnh
	 FxAMmcXRK/KFSeGPhJAK1dRktqGEqvyzVlT7ELHfdRbrzXcjemcjWwisJCMKy+aef6sSb
	 1iz+RB/YfnxsqgH+jkf43AEPM/4Atf5LyJ5tFz9URIzMv45mOECS04S8W8q/3O0yBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zr2XozAf3ONnAcHKndVIqsBIP/hBle9HvEnF7/IbhnE=;
	b=XdenhzaEpvGboemDmmVARGrx8YuLHtyf2CoraveZjxZHuQl1yG4KKk3FGchclAnyVgoZ
	 NCDxo+gX7FTzyObuBl6mcRXOcFxMGJHoLWX6JLdjOnSPGPYFhf4aoZ3L2SuSx45iaARYx
	 JfQDqMOUwT+KtKQ3aU/CtgrbQ5fY4kX1tCEZBiN4pYW37Q9seuF/nPSqS/KSDzr8KFSTU
	 JRJRx/nLrSZbokdPvkAgi451Z2kxmgOrivaYDwZmzjSPi2m4ivT4NsgmqG2EFISug+6Vn
	 3eMthGy4epd0+xK4WPpaMz1S9mrb4V7nALZ9o8SrWpGlUdgWUwb53vlIhEP0bDhjqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hhCw8247;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFB7606A31D;
	Wed, 16 Dec 2026 16:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hhCw8247
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D832B1F00936;
	Wed, 16 Dec 2026 16:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439587;
	bh=zr2XozAf3ONnAcHKndVIqsBIP/hBle9HvEnF7/IbhnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hhCw8247uWKSDj3lZJ/dGVJvVbCHrA/4gsBR1iw2osaxFXXr54Izh8/UO29zJFlpf
	 bUwSPvrnS5dQh8EgDyuqB6SUguIBoecRSyqonHFqDdXFlB0tf7pfEwBWzRyZM9KjPz
	 EqojH8CLwmTwazIveeEu5kt6FmnnXVUFnXeK2tNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 749/986] Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
Date: Wed, 16 Dec 2026 15:50:08 +0100
Message-ID: <20261216145346.866463994@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


