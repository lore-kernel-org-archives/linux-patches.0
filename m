Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443898;
	b=Vs/6Ec2P+oMJN1rLVdLKhy2yi7h0AajpP9Fg4mV3PcU43uuW6rXT6oMYRlE2z6e/4a3j
	 M9c0zsuG6UXjWqUNC8DyyqBdgsMQp24/ErZk8Bu73xC1VocrCO5xJdAQLphl7WKiOtb7A
	 sCJG3K/NPqUcbTYofvftEC1wlOtz6A/wd5GyGOE2BPJmt18YUq93VZmtqioBmFq+G1HfQ
	 CNIUIyRuyrI+XWbJ2vao+DjNU3L0kg757PhMuCgLQAADNJ4TL8hPD150LEYfxYP9q55fk
	 JPn8gv28WQLfQrd/ohbVEw2X4Ivir1mk/pf0jJhMDLf+ch4mqN7Z30UOOuVdKLT3sLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xYHCbYJygOdCS8x6hv5eozQSYfXNkPkminN1J5FFJ8s=;
	b=eR7M/i4t89gDunri3rGEQ+DPg0KTQWTxv5z32zKqDeRFmYqXs8fYOAjbDojiDhlnnyOj
	 c2c9/7qagl/ZI0qIn76p6N1hoaRCx/zKfZTmfpI1mmfTJtRh+ofZhv9PiCR/3NLBxJ24z
	 jyy5DLd7zjYTZOw0Xa6AO0DnEp04I8/RWMYluiXFbVc9UaHZACt/LrYz3tt4UeoLjvtd6
	 pzFBdXjbq0JnP//q46Y7I7y5QuUbF4Ksi78Pmd87M58ns/EHLryE6uk+DZuiGRBPhNa0x
	 atmnH6qJLEGtn5+7bNVJLdi05OeOn7epn/l1aP5o4DEd/vNP+xhTSpfIbbflawBKvUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="R4TEbg/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F5D606A33D;
	Wed, 16 Dec 2026 17:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R4TEbg/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E791F00936;
	Wed, 16 Dec 2026 17:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443898;
	bh=xYHCbYJygOdCS8x6hv5eozQSYfXNkPkminN1J5FFJ8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R4TEbg/ONXJcy71Nk5eRQVFsvAq0OKOwikUQeVjZjhzo1HBCaLSt4Oa80ZCZqms6A
	 VqCjF2LaaDHVzdXautzwBpOxtUfWUASlEKUucxuNZMfIsjX0XmKMnwsJbdufTVHx4Q
	 NHUXTbmwn2xSLIdPRjXHqnC3wgRNL9/EZ+BAr+0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 550/631] Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
Date: Wed, 16 Dec 2026 15:52:06 +0100
Message-ID: <20261216145308.817316220@linuxfoundation.org>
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
@@ -170,7 +170,7 @@ void rmi_set_attn_data(struct rmi_device
 	struct rmi4_attn_data attn_data;
 	void *fifo_data;
 
-	if (!drvdata->enabled)
+	if (!drvdata || !drvdata->enabled)
 		return;
 
 	fifo_data = kmemdup(data, size, GFP_ATOMIC);


