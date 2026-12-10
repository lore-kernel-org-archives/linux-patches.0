Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915176;
	b=jGrZ4tkWwSmFWlRQJu32WcakCmXL5W0an0y0sGL1RVtV/yW9lKwX0CrtTmLyCOybRZzC
	 uz7WRVCZ4hHrO0LhTpjqBpfsRbkec+mEIRINK2p7Z3bfkwSmY1RCQ+WMvaENpdbWoG8nK
	 PKrMXPClyJLdZ2H8AfrVY7xAfplVp4181E4ES7saKfuxGF9mkZVmd3Gfem+pI3FIjBKBY
	 ep7SC2ZpULOIL5IHhpR4tGweiVKMH3QDD/SKKn9nOLhbg76gFhaUF2d3Kkf28wylYmkmr
	 FESTDwqIJd8ZtuewHXZW2zxJhfiUrn5nMomwzgnio1xxdyhFwTGtxfmEXqGqmVdeX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=96ZqSI7D53YqWpnXEKSIyo6dZUlKxiI2p7T7Qum7k+c=;
	b=3EdejzJlYum1uw6zmLl6qBgrtULB+LG8sNh5mmsxZoMQPv/O6kkxcdLSe/vpq6ieEBNc
	 we1v8vdHJYp3BExaB6MAgwsmyi5jKeR+bZf/JIX3MV+TjaPHBtmzDZEBwL3K/5NCunLlS
	 WAq/7GIPGye1kd3hcnjCiYWDP+sQo5KlC6Lb8LnFthlQoGGTSP11jZk1SlLX3Ue7mptjt
	 qps6I60wDGC/XlFTmZgTKE98KPsO6aRwF5B8oc775eP6hA4KxwlBV8UH8Vhpf+5YKJint
	 Ta8CwDtIABDbT7UBqkQD5r8NA2bXMmydcnFLCBAGqA90QLl3LkKKbPz3unr17vtOk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=teYF4ShH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A09606A31A;
	Thu, 10 Dec 2026 15:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=teYF4ShH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7A41F0092B;
	Thu, 10 Dec 2026 15:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915176;
	bh=96ZqSI7D53YqWpnXEKSIyo6dZUlKxiI2p7T7Qum7k+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=teYF4ShHIsObKGJR5GnZoXLTtUW83ljRm3mG10v2IxxrWwUOhgScIlBAsmBwVJGqd
	 v9mJyd2AoX0lvo28GfXw5n8EGbaKZBiuOteq81x/vIfyBYEnDwSvU2RWqrLc3Utsvz
	 pl9f/KEAzFJEeevYSEL4Gb8fGHrm7NBO5W9qXJxk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 531/592] usb: storage: shuttle_usbat: set the ATA sector size at device init
Date: Thu, 10 Dec 2026 14:40:02 +0100
Message-ID: <20261210134045.671580325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit 39cbb13df4c3eebd3285407ea3c6df0ad7f22136 upstream.

usbat_flash_read_data() and usbat_flash_write_data() divide the transfer
length by info->ssize to turn it into an ATA sector count.  info->ssize is
only assigned in the READ CAPACITY handler, so it is still zero when a
read request arrives earlier.

Such a request is sent during device scan: sd_probe() starts with
media_present set and usb-storage sets read_before_ms for every device, so
sd_revalidate_disk() calls sd_read_block_zero() right after
sd_read_capacity(), even when READ CAPACITY failed, because
read_capacity_error() deliberately keeps media_present set for drives that
fail it with media loaded.  A CompactFlash reader that does not complete
the READ CAPACITY sequence, for example because a register access is
stalled, therefore reaches usbat_flash_read_data() with info->ssize == 0:

  Oops: divide error
  RIP: 0010:usbat_flash_read_data+0x2a4/0x5c0

The ATA sector size of these readers is fixed at 512 bytes, so record it
when the USBAT flash transport is selected, instead of waiting for a READ
CAPACITY command to succeed.  The datafab and jumpshot drivers, which
share this code, already set it during device identification for the same
reason.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable <stable@kernel.org>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261117012707.5858-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/shuttle_usbat.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/storage/shuttle_usbat.c
+++ b/drivers/usb/storage/shuttle_usbat.c
@@ -1038,6 +1038,8 @@ static int usbat_set_transport(struct us
 		break;
 
 	case USBAT_DEV_FLASH:
+		/* The ATA sector size of these readers is fixed at 512 bytes */
+		info->ssize = 0x200;
 		us->transport = usbat_flash_transport;
 		break;
 	}
@@ -1703,8 +1705,6 @@ static int usbat_flash_transport(struct
 		if (rc != USB_STOR_TRANSPORT_GOOD)
 			return rc;
 
-		/* hard coded 512 byte sectors as per ATA spec */
-		info->ssize = 0x200;
 		usb_stor_dbg(us, "READ_CAPACITY: %ld sectors, %ld bytes per sector\n",
 			     info->sectors, info->ssize);
 


