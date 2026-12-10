Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917939;
	b=0CV1918AyWH2PZ5tRFaTmmtFrevl32BAwCndSJFE26cDKnSDIxsfHKAlbKQVdZA46haU
	 98eV/H45sA7ctmw/oMMB3KUoxmR2VaUlz894B+jYcXBoLsC9Xg+Wb69AUEYD6rqPry6w7
	 xQ9QW1RFlfFx8N0/5bbCemdBscqVelKWEE2AHOgN0jjz4MRYhv4e7LQO8HxtJvnCc24fU
	 1n+CPAVbqDzX58NbAK5iK1qQJYc5zz59FBYah9DGlVsE9SLEdRLrgXYLm5x3AzoAiyO9P
	 R1Q4isrGuW6tV4NcOzro5CWROT3NZgg18xXYxdinXkieip+9uujZdEmLmuyxw66QnEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70VGzSCNZihyQAGyHHtWOvRoqjrgyCUogmzO2EWaypE=;
	b=ARmq8fttCiNXiot6Ox+pYqYxAzO/77vvjV+2aChW1SeeT/3HDHMI9vWPypuRIazhayVG
	 cmk+tbfyDOxzejEef+uUcCq17/Dbwhw+oNAknsgaAIotFxZ08Oac/E1VSM1+KaKCqGwje
	 2EDEz82tGsZsO6NSo2gCr9MZH9qQCMM7ZwlutM1oWU3MHaXbveL+9VBriG1kA1VnMqw+e
	 ILv5rSxSSyGV5AGuFATBI5rWxvc20+gEhI0Iz/6d55egDgmXWYbWkb9N3aHMk0HA+U27s
	 JfN9n5pKxf7kSquAWiZ02h/nKAygeb2kN786V7KAgyrsRkhgIHwz9rdPCbSaxqq5gVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qykUWAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1219606A31A;
	Thu, 10 Dec 2026 15:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qykUWAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F03A1F0092B;
	Thu, 10 Dec 2026 15:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917938;
	bh=70VGzSCNZihyQAGyHHtWOvRoqjrgyCUogmzO2EWaypE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0qykUWAeGKhJ7L82SqcdOqVT22qlleagPF/ipYhvtCWxJPLkvS5mt7O3OIMBKyGKC
	 Y8xvTgt9cYyPSiBT5n9TKxO2guFVdLhWX42Y190HnCErK9Yjr9kJfxi/RO4JRN6K2m
	 fM366kFcHPrXE9EXlI44GzUNmEjnevhAufZupyKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.1 408/443] usb: storage: shuttle_usbat: set the ATA sector size at device init
Date: Thu, 10 Dec 2026 14:40:11 +0100
Message-ID: <20261210134030.905761813@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
 


