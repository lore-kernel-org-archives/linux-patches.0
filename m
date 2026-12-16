Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445506;
	b=oqQoWq3sxDf8aMMMXLFMz4cKg3nO0z8F0IYh5531G9roRtuBr7VmED1eqZ1Qre8Fto4q
	 fQki+YmuAWXatq9LbNSG0MuXm+9YlYCI8Ra5+2rFCLT30kgHlfuue/YVyFybY3Cm4IbeU
	 xYHx7G2LuXBL/XFsfoBnosjteGmqOGNU+voJYD/OqOaMVEqt/E1/SLwS36VMnHZ7jOSob
	 voKfli1Wd41gOPFGpdRZcP5XEwXU4bgk4NrHdACK9qVFAvqxUgk9j41TK8xehnENHr/Z+
	 uNiF1/oQjLd/r5xa0nAnSMX7ty21M0WR4gsnXNQk/iTNipQY8IOc651CRa3cT4pZ4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lsLn82ysaxj/QxB0oE+3rX6lPzY1X1uGqohAzqoIg40=;
	b=IaE0NIUFz/1TO1AJQ3Hm55UoLcrL3QzJ6qWcURAGEe1SUno7VcnU4/Ffgk7DZodQSeFY
	 20SsBJZhiDA+1eRC1sfd9I0VY0lJaAvUXxfHX13FpXFeqFvUhLosaOhnS56QAmlMekhkD
	 8wNS8SLVaxQC2HgwkWWUa5lGCKBENDix58PWp6QRilvPRxkHPQBKlP8uADRquMQsZuZdq
	 ZieDQYrtlutiiKHMZkEYzqpgKEA9Gbgg/VjR0kJj3KnXEuCsTTnPK/TYPDi+0nLDThsBQ
	 aohMk5o3I8786Tq/TJn4iHyFfwtYIVxtdiiKjyctBNdcU/9WymMqInbrSa3FbPq1QqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x56sNHVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDEB606A31D;
	Wed, 16 Dec 2026 18:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x56sNHVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5D61F01562;
	Wed, 16 Dec 2026 18:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445506;
	bh=lsLn82ysaxj/QxB0oE+3rX6lPzY1X1uGqohAzqoIg40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x56sNHVMUfVXhkJjvupSg5XXUxbaSuhdNfV9Eno41+ulKXQiBAy1DdjqfnLT1Tjm3
	 M6pnWKLboKBkL9XCFX1YkUXYYF9UC9cc+6sfTLK/0cRJvshLh1VWiWMxGib/enObj5
	 SkOWcVPDeWyfaKGi8jvx/y5H2F5WpxEW28UybqBw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 484/540] Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
Date: Wed, 16 Dec 2026 15:52:21 +0100
Message-ID: <20261216145259.606784678@linuxfoundation.org>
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


