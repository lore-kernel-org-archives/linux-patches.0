Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435940;
	b=siPb6xPgOC5DJen1iY4qfz0AbuKZvYjNfUoYrVOmAVWyKKo22rl544+3HhGr/DouQlDo
	 dne0ChxyCS2PAK68IHiBBXE3/KxlPvvkH/iyrxhEIaexOXDuarXTRygb0TOZIe8Zydvih
	 +wbaqVC4fd9Xl2JZ+XStVMkmwCoJmzYRWzDH4WNvtPjRjcp/IGcYlFzSn1TvmnHYor1b5
	 vylLNppAR47e0UxrBChpjxVv3Zw/X/rL3fgFtql+fH3DNnnIZf7LGCIUwIhUi6hKfLRrc
	 +3/jDc5KonMDPbN9UoZhtc5GMfgQOmHIYp8w/5Hzu3ZX3wPaC6cg41uQ6ZJv4LoO0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y7NTrWz6/3yJqwsuCZB7kOXb5wBgy17JfRTgR/olQhw=;
	b=Y4YkAPkvfV7Rl/IaUlFTjgCYAMq1ebHmCHHfvOKApurpRe2bljFKUACY3RkGaV0U2XQD
	 ditozU4+zJNOWivoDr2n+O0dsKv0g+wL+aOCMNRVREbu+8vyFEtTba85MtaSXN9HuWhcN
	 n3Mh58J2WOcXzyJu/KfPvVsLGmNEAUoE9gtL63/KS/4KpfVRzFFNYwp70WSuogevDSqnj
	 kIARasY+tFPqBs0CjwKRmm641/TB2pX8az/EO+iboelAgWmXMm51kq/na05jNRUw1+Jdl
	 C+KDYmI3vz5603aFwOFeUxeNzEqWGx+Oy+pqbvtBy7j80VVsQoJb+DdbHtlTz3ytvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W77Uxj2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54444606A320;
	Wed, 16 Dec 2026 15:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W77Uxj2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91ED1F00936;
	Wed, 16 Dec 2026 15:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435940;
	bh=Y7NTrWz6/3yJqwsuCZB7kOXb5wBgy17JfRTgR/olQhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W77Uxj2dX9NAHVip5ER7lg7UkBckU11oMSLuY6jhMT8EADoHqipZ00IrzE5yP69Up
	 E7U+EGErLomdqrO/DKaJkIRo/5EU4N00rQnTPBP9gCnU1Ku5wAqxc/TSLyh8LP6ec/
	 PrQ0guN2YOfr8OZOk/MpapMjj9JZqrT3/l4SpLl8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0878/1124] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Wed, 16 Dec 2026 15:50:19 +0100
Message-ID: <20261216145404.806849369@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9 upstream.

stinger_connect() allocates struct stinger with kmalloc_obj() without
initialising the signed packet index stinger->idx.

When serial bytes arrive in stinger_interrupt(), negative values of
stinger->idx pass the stinger->idx < STINGER_MAX_LENGTH check and cause
stinger->data[stinger->idx++] to write before the start of stinger->data
on the heap, corrupting stinger->dev or adjacent slab memory.  Initial
values of 4 or greater never match the stinger->idx == 4 reset check and
permanently wedge packet assembly.

Allocate struct stinger with kzalloc_obj() so stinger->idx and the
packet buffer start zeroed.

Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
Closes: https://sashiko.dev/#/bug/linux-bad333c0-5b62-4ca5-ad93-204400bcba3a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/joystick/stinger.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/input/joystick/stinger.c
+++ b/drivers/input/joystick/stinger.c
@@ -118,7 +118,7 @@ static int stinger_connect(struct serio
 	struct input_dev *input_dev;
 	int err = -ENOMEM;
 
-	stinger = kmalloc_obj(*stinger);
+	stinger = kzalloc_obj(*stinger);
 	input_dev = input_allocate_device();
 	if (!stinger || !input_dev)
 		goto fail1;


