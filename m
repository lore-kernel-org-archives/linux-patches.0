Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435951;
	b=FL7VFjAQzMeQFXUEBdtyDQKZqGDke7g4qiC953+xzUW12d099MBR83LYfLeGeJMyUFW4
	 C3TFF6Hw7pZap5/KSIMkPyw1le4vMBZhY/Mz8eTect30ebJ8j2juIK3zOpJScxzG16DFG
	 tHnVZz92FPwC06sR3HnDbQll4hUVoCOMEHcesngDX06RqJZdqJQ95RfuD6ZMNe9IBMotU
	 uXl2gsEa/xafosAE5cK8LS10tf3bYB/0sguKdJiFcvCgqHXAAms25y7RDC2TL4zMRAk6w
	 eLybd7ur9dhrHaO+kCZqFN5VuSJXwIgqNYKcmlGjOhauCZhk8/u4MlEjEuMd9gu3Reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=60Bg5uEDyHQ4mgejzId7RN2Sz4nNUcRNSTfIAoBRdIE=;
	b=W9cQSvbj+QIPQdR9lPk8jfgEzp/lIbJq4VUZ+MZ9j3uQ/DDEswjZAaa7SmNMzazKaYhR
	 54B8m5p0i4Ww50j1Ha913yov+vomLyrs07BxOFhS6RfD79OCrdOy3KD0R8l8ESRPjCXgU
	 Ww5yXkj2Er/YA/Z7bKD/bifeVyIcx/OzYnCbx8OGaVAHY+sDK6djfzegY69mO+qKg4LAp
	 gI6IQkUkwjgV+APPFEiQOPgVm8HiPfW28KI0+Eb4w+jFt3V66oLFvwVcFQcFjbXbwthdJ
	 PjEW38M4IAGdtJ4QznXnTK6JHKfKVMbp4AkaU+/0CYcWh4cATLyXFtXpZ5qY3+TdA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKgRlZNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576F6606A31D;
	Wed, 16 Dec 2026 15:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKgRlZNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA6E1F01562;
	Wed, 16 Dec 2026 15:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435951;
	bh=60Bg5uEDyHQ4mgejzId7RN2Sz4nNUcRNSTfIAoBRdIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKgRlZNj2R9XBNBfU/gEH2D660dkzWvLgbDRLYiNN56ehOHh1updWUhEM0/LrBWdX
	 aJpK7iNT5MNmWENwVmwu4507hJkPWH9QDkYUJt8kBVpi4faCYUYLQYK6/AiAGfaCpu
	 hmcNHmQH5N44eAryIa01Zo/pMLdYImFFCtKwRyuk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0882/1124] Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
Date: Wed, 16 Dec 2026 15:50:23 +0100
Message-ID: <20261216145404.899442015@linuxfoundation.org>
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

commit 0ce50f9fd7b29ecc92f105c63c6f000d5cf7912f upstream.

Transport drivers such as hid-rmi remain registered and continue
delivering attention reports via rmi_set_attn_data() even if the
physical RMI driver failed to probe rmi_dev or was unbound via sysfs.

When rmi_dev is unbound, dev_get_drvdata(&rmi_dev->dev) returns NULL and
rmi_set_attn_data() dereferences drvdata->enabled in interrupt context.

Check that drvdata is non-NULL before accessing drvdata->enabled,
matching rmi_process_interrupt_requests(), rmi_driver_suspend(), and
rmi_driver_resume().

Fixes: b908d3cd812a ("Input: synaptics-rmi4 - allow to add attention data")
Closes: https://sashiko.dev/#/bug/linux-0165ea80-0dcb-4d48-96cf-e2c1532199a0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-7-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/rmi4/rmi_driver.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/input/rmi4/rmi_driver.c
+++ b/drivers/input/rmi4/rmi_driver.c
@@ -172,7 +172,7 @@ void rmi_set_attn_data(struct rmi_device
 	struct rmi4_attn_data attn_data;
 	void *fifo_data;
 
-	if (!drvdata->enabled)
+	if (!drvdata || !drvdata->enabled)
 		return;
 
 	fifo_data = kmemdup(data, size, GFP_ATOMIC);


