Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442057;
	b=wRXxwNQmsdH351ialqSqin0ms2ZdaBqZgaw10sRiSDNd99DmXc5OWMU/wuSsdEl0N0n0
	 4a7OsRQdlBWIxz68GXIOTrDiky+YpGTJFRpiG9NXxnyeadYqWVmF3kLXJFFUyD/lTK6z1
	 ZjEhfsWJYlCXEZl+E0MNPbKa5zXDRzC9ry5k/WWnmyZpFofUZlbpebxJgywXwD7rVM7Zc
	 B1GX5QmT8LoDEHzc7IydyJq45tfwpaxlnUbfPxQ/jlzuQCWaKrPWRf5nnitPpGTetmWv9
	 L3yBgGihAEAcfDbVhGSlAfXspk282qAcdpJ3mpUsB7KYrrlsAaPa8RUV1m2ZgPfyrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e91O+1TGFxR1l5O62/Iyc1SQ6yv9uTp6ZosfGP8eduw=;
	b=4RaLlgx+oQV/URGTGQATIXg8R7mtP5zcJ3Ey53gHIC/DB2swYJK9j0c4H0rBlC9BI3qx
	 j4sAQwG93H8JpXTciZI8IrhTuiaVmO32yk5FpYSbDe91BLn0qr9zyuHqocgmsemBXiK9W
	 UvnNpnNq35p6dGIBnHG9wb8QX80KUeEFp7ydbpP/7UuXpt75xvL5wGdtuiPFPnadaSzJP
	 WLeu2Uj2e2mp0W4IvTWUESZNGDaUS4C6WPIyYPPs5jLDtm8tdm+8z/5AY53EnXUgJQQGF
	 JUTlY5oMwqTF4Hu5GZoqG1L/J6bKX8hG9s0/BbaVID9/IwUgTYFXktcINzNxZZ3mtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DP+y7GVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759A9606A320;
	Wed, 16 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DP+y7GVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F811F00936;
	Wed, 16 Dec 2026 17:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442057;
	bh=e91O+1TGFxR1l5O62/Iyc1SQ6yv9uTp6ZosfGP8eduw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DP+y7GVWfMdlhFPrlaMhSG5BSiuitmSPh3ujdQX5jE9Y5P2lb1UdhdO8PAKd8QUyP
	 yhkjC240r3JLOqLSRBLlyuQyTO0mw2I4Gg1jOP7PdZL3W8OleOXeWIxzFwE4zUd82h
	 sd84oqEKIgSTHJLzv1lo2qrgnBSsG3ZBx/cFBYbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 646/747] Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
Date: Wed, 16 Dec 2026 15:51:56 +0100
Message-ID: <20261216145322.890617031@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


