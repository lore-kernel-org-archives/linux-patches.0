Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439727;
	b=CyGJLJ1GBCHwYDZk3EGtOMw6t5MZSf0PgaLTsWrfVHAsuv3kugOlFKPVLpecgWGBJxA8
	 0C24E74RLa5/wmqXuJgq/sOkwibZns7/Ub0N+zyFjrDdVbxqMdakMfvZdKNn5aaeJeW2G
	 dMn+kZGZo6AzTKzWgWRDrE3E8uxiMQsloCmhJItNe6T+/Mfuf1r9J8X79RoUprI/D3frt
	 dPZZ1S0LEQRVwBZLH0xGus93MV7hLkWGjNwXbyuVowss4Zg4mQ2y2TgqmqiEcOO5SqgST
	 mV97kplqtv49rkzRr3MqDpX/+tdOtj+mtES0rKCOt/2S4Phgv8grYKDDN+YHO8YAD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DCjfuczrnSmmsHCL6heQ/fsmcajondrqw4qrEEnxm3A=;
	b=uwoDpGRBm/3k+6bvvFNU+ZNPxeFNexpZ+6j/FZx5o4c/3P4H75pusWbKCkcnTK4C9ymo
	 KRCY4jXnrrlXwISGisPC3HzCVWSHnxvPLB1ou8zckQSrZqhqomIleCiKx4beOc0CgHYz+
	 2J2jaC+WjBHBYcvKKfbTiAgLSjQh74UQytsEw5zY84JO37okOkcYRlfkWkGfrKwcVkVVk
	 CT1hp43mXc/Z+w6XCigp3hl95ctaa8X8q1JFYmZVzd/YlygnnNlpjNcSE6abGUXbPI1f5
	 qjRqsgw0syHSYcKFhxWm+ismWxpMth8aWT7o8PDCwWJJEpL7Siv3fUIvH/AlncbgvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2CxU85+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5703606A31D;
	Wed, 16 Dec 2026 16:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2CxU85+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055A91F00936;
	Wed, 16 Dec 2026 16:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439727;
	bh=DCjfuczrnSmmsHCL6heQ/fsmcajondrqw4qrEEnxm3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2CxU85+Y1U6LOVI8ZmNVI9zZosHdHE4AX+Ac17SpDkkBQiyN+ajuDBQ0x4UGbGMPg
	 iHwpnBCB2T+kydn7mG0nIjWy3M4XmfKtyouYfoRGPVaP6QISuOXwsM2CkeGLL9uKG3
	 rXW16Bu/jHNbqzMRE0ckcMjfOaZMbkeZMI96tuHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 762/986] memstick: rtsx_usb_ms: disable poll_card work on removal
Date: Wed, 16 Dec 2026 15:50:21 +0100
Message-ID: <20261216145347.183051819@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit b3aebfc62ab0efef6c57034ab635dec8b7b30663 upstream.

rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
concurrent rtsx_usb_ms_set_param() that already read eject as false
can queue the work after the cancel. Its callers, memstick_check() and
ms_block error recovery, are stopped only by the later
memstick_remove_host(). The delayed work can therefore run after
memstick_free_host() frees the host.

Use disable_delayed_work_sync() to drain the work and reject later
queueing. Probe initializes fresh work on rebind.

Found by a static analysis tool under development.

Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in rtsx_usb_ms_drv_remove")
Cc: stable@vger.kernel.org # v6.10+
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/host/rtsx_usb_ms.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/host/rtsx_usb_ms.c
+++ b/drivers/memstick/host/rtsx_usb_ms.c
@@ -820,7 +820,7 @@ static void rtsx_usb_ms_drv_remove(struc
 	host->eject = true;
 	msh->removing = true;
 	flush_work(&host->handle_req);
-	cancel_delayed_work_sync(&host->poll_card);
+	disable_delayed_work_sync(&host->poll_card);
 
 	/* Balance possible unbalanced usage count
 	 * e.g. unconditional module removal


