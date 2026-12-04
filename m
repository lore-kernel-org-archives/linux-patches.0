Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382544;
	b=hBo4tX2gdd0zjZ/1akVsUuO1Q1ecS+u+r0F3FWylq7etvKB7XsfPMdu+xR0PQ9+1kIWT
	 IqBN3mk1WgSUfVzVd7wfrCoMlgEcjRCxow/+rbpQSITPXJjpMSjy66826FcR5AXwIxfS5
	 eBIFKILx5UrhROCrGTnpCZ0rY64iZMUUjm7blHi7vO0pHMYx8a4wVIGtvEgS8S25rcDKV
	 j7bEyCjkY356+YXhMFJw/bR6qP+8BMQTQSrSk6F/kfrXmPqAPWT1kcvt7hsbJ0KLC5zeG
	 FlzAved573IVOyHTU4tKeexmEA79iyk7SaCWgayTXvFun+0edZsdzXR7QJ7KwHGrRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LQIF4L+Uhxl/o1r7d2PJd4vvOGVeUFrMZdrZUJJudug=;
	b=LtUzeHVV7UVTnZeXgDAVCHFr1LkDvy2YZDIeMJ/OD5pTG8k9XS6CnEQmwxwOAkC0psCg
	 3SIyyPSt9RaRxCBRBA086cViogzpns4P+R1miSj6BVleOrK1CoypqcU+dzT5AynzkRuQw
	 RfYkrqBsXyHI4RtF/m2quH3soltOGf6n6uVTGHMZoVmFoMkLio8VM7OMCNA/hmJu/Ld8k
	 MynN7bGoWp7y3e9HyaDI5w9AAWTpjVP25xtNS+koKpihUEzQMBwJTjcTqmzlLS/MPYS8f
	 8v9G3PBt8WG1uLsf5usjq4hdggbppSFYzdXWzaOkGDGhEKRGAsfSqi712aD/dbtaG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sQoby4pf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463B4606A32D;
	Fri,  4 Dec 2026 11:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sQoby4pf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B617E1F00897;
	Fri,  4 Dec 2026 11:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382544;
	bh=LQIF4L+Uhxl/o1r7d2PJd4vvOGVeUFrMZdrZUJJudug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sQoby4pfVZLb23k8fU4U10JdNICMB1cwGzZcvAzIN2odh6XuGgEhBrST8D2w2ydlr
	 4CxbATgV5oZB5tEZRt6cnE3Cwjx45lPnPe5URj8/jBVuJtznVKX/QIuptJz1mVknrR
	 R8DFBxn+4F1PjB5LMylIhfCWBOUxTx+suh5j2PU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Verbovoy <ivanverbovoy@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 457/703] Input: da7280 - do not advertise FF_GAIN
Date: Fri,  4 Dec 2026 19:05:56 +0900
Message-ID: <20261204100639.942532733@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Ivan Verbovoy <ivanverbovoy@gmail.com>

commit c1f4db7e869ce7dafd1811a75b392740985e1199 upstream.

The driver sets FF_GAIN in the device's force feedback capabilities but
provides no set_gain() callback. input_ff_event() checks the capability
bit, not the callback, before calling ff->set_gain(), so an EV_FF/FF_GAIN
event written to the event node by any process with write access to it
calls through a NULL pointer.

The driver has no global gain to set: a constant effect carries its own
level, and a periodic effect plays a pattern from the device's waveform
memory. Drop FF_GAIN from the capabilities, so that input_ff_event()
ignores such an event.

Fixes: cd3f609823a5 ("Input: new da7280 haptic driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Verbovoy <ivanverbovoy@gmail.com>
Link: https://patch.msgid.link/20261109-da7280-fixes-v1-1-09cc3650261c@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/da7280.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/input/misc/da7280.c
+++ b/drivers/input/misc/da7280.c
@@ -1227,7 +1227,6 @@ static int da7280_probe(struct i2c_clien
 	input_set_capability(haptics->input_dev, EV_FF, FF_PERIODIC);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CUSTOM);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CONSTANT);
-	input_set_capability(haptics->input_dev, EV_FF, FF_GAIN);
 
 	error = input_ff_create(haptics->input_dev,
 				DA7280_FF_EFFECT_COUNT_MAX);


