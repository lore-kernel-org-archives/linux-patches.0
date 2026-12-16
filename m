Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443907;
	b=CwHE/ZpXUo1FPV8f5Qu4wEC6kk7VRdq4k0Nrj33/Ygz4LMCm44uois6usWczBX9qJxjv
	 FFPIrzpBQwa93tJvedJsMhjS7VJrKKSIvjTOsokjL5YfZ2qSTsSmaB3Joe89im+6M3txq
	 insdp1V0Zow5ZqOH7v1SmByT4UVgEC5C8wfyx7uvhYBX3+6HICstdaydYu8+w55OVQRSQ
	 kAk7xvaPJAhosO+vZ6aJmDs3+Vvg2DyuH9sb3ZkHs2PGM2wFVVmxjMttEA0NC0tigeZjc
	 eQh+kkCBGI4AaXot40W2YzYpkdX1evyGnyom8g8jl1FMl25S/GaWmz3wV1ExQVLcJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yd/GLC2oLFa6Jw0ewVIISz7JWG1JuKxXDnJ/oeZbs5g=;
	b=2T/72hf9MR4QLZbX9e/XWw7gjC5gGG2oOJd1UKYC+1hdyQu//rLyuvKcZBT1BBYsu2rT
	 wtlaljmZQ6Nx91yHguuw5iPC0jlvtiQ6EH01MJgQG4W6RAbvMriPYZSVFZnvwOO2Kb9ll
	 Q3DOFfMV+jDCfy4ZVrrA5N52/yJe3ZCIo9K1Yjpa0R81De3Trw6f9HRkmmXXigrV4ia0W
	 3rOJe/ZkI/rv2BJvHGzp6N30rWum9TABOBWqJahX8Vth/QLdTX25CWYOPjfQssw5x1IIV
	 GUpOiyBgOCXTokELbVTjl3FSvMnRcrtztx5dgtX/jV4CttrJ/8BEUlSUVkB2C9kyfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="k/cO5nv1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C30606A33A;
	Wed, 16 Dec 2026 17:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k/cO5nv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08211F00936;
	Wed, 16 Dec 2026 17:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443907;
	bh=Yd/GLC2oLFa6Jw0ewVIISz7JWG1JuKxXDnJ/oeZbs5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k/cO5nv1NAnHaKLAQkVl/11QjRYnjAfJtqneuDyayLWY58ThQbyGlfhAr/mLaV07C
	 TtaTtSO9Bn3arC/mCN8R0rQNit8nAxApiCz/Bp9B94IMSCjCjVQSggaNJaAXTTGnFw
	 McccCc/pmYzxNCsXZFrux5ciZ5U0y6eKfeWqdEDM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 553/631] Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
Date: Wed, 16 Dec 2026 15:52:09 +0100
Message-ID: <20261216145308.897494527@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


