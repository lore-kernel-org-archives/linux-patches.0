Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389327;
	b=Dkw4rP3fBzlIak9Kc3ezvKACpGAR9PS2h9G8fbPJsT015XzHWkizZSWNBP9PpY6LFeNl
	 KE0yyn1uBFICC+5mF8sLIH2K65mCyGu6+JSmM+ecxnXGVNSy2CPO9mwsqcKM5C0hXZaAa
	 4UfaetwJg2eeEvKVb535AHkUBbgKaztCfeV5y9XefuNCEoBADV//3zZtw0Oqpvo4CF8SJ
	 YtECqdybW6iok2bEfrWOIkknlsAFYB1++QSZhyOwjByAsdA9Dkv/w9RKsiqbo5txG9OUC
	 vjblyluH4vbOGBAqicceBX+8EAxiI91fsBWDkPkWcjilj/548HDxjWXvKSLl0OCpdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hiP9k7a/EX0kxBdOxWkdiGAZNkixnGleCYmHhIejMIg=;
	b=a3i5m1PIzA0noGi7LMoacwOwKkCj9oRCDLvc8/SS68VVPrrY79LrQ/MojReiq1aoITss
	 ihhKEiWdq9P08imbofCFVN9LCIQva4SskJGQe3DkuvsBwhiM3vZLCXK9FIeofLD7RYB47
	 nvrvjGHjymOVne0cALK8APAoYDhujyYKjAIIYJK8lLxf7V33dunKxWRfJhZaNTUIEoavc
	 CrnWTjPwJmO4xskzMaPm7gGBfWQW3p6+e6EBGxPOyebf4XCKxICObR/Fbki9CT5Xnkf9X
	 mf1GWUKxOcPx/DH6OFNikm0uqnTh78BWx1KCRJ7FUXaZVUWZE8bq5+I96nnamF9s18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK8QysD7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8802E606A338;
	Fri,  4 Dec 2026 13:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK8QysD7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0373B1F00935;
	Fri,  4 Dec 2026 13:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389327;
	bh=hiP9k7a/EX0kxBdOxWkdiGAZNkixnGleCYmHhIejMIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bK8QysD7IRBR0apvgQQ9yVBFo3+Spqgzetyawn8jgsnNsYoCIzVvqI6KZaMQE/Jct
	 HN1p84fBYtzp45UvrbAXsN2GA/11bWMqI0sUcOKWJSbGyZM1Q0kqLVeUwlmIHkOCo2
	 tqhLprPXFCYz1oa3LVbRQUf8TpgTuYbye4sizTZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Verbovoy <ivanverbovoy@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 0951/1059] Input: da7280 - do not advertise FF_GAIN
Date: Fri,  4 Dec 2026 19:08:02 +0900
Message-ID: <20261204100708.654868831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
@@ -1229,7 +1229,6 @@ static int da7280_probe(struct i2c_clien
 	input_set_capability(haptics->input_dev, EV_FF, FF_PERIODIC);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CUSTOM);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CONSTANT);
-	input_set_capability(haptics->input_dev, EV_FF, FF_GAIN);
 
 	error = input_ff_create(haptics->input_dev,
 				DA7280_FF_EFFECT_COUNT_MAX);


