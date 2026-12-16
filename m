Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436009;
	b=GdnL6E+dNFYOmubyHmO6po7qsjoGwme1Grq0M5oeubr2zWPKnop0hW/bYfeqfpu7T0F/
	 dn5u6XHyDFleW0QyRh5G4INpRHmcVvgsmvdvu9a+IWHdtxumlK+XFXXxCOow9GPY6LqLz
	 KdQ4WkQUQ8TCSJcwo8HmGCC5aXPrTnkkDdXNHvLj5HCsQhe2wVRHoG1KcawoZOoODVe+W
	 T11hIrSGMVRWDz53j5SgQa3ULH+XjLsG/mdgBHL/et1QeyNtMMfZB30UWFKn3czwvucSO
	 jsV8Y9scTYtvh4F55iFnEBDaywrvn+/YUFfOi0iOjOXFfGEaz+zEf2+iFo81M3UP7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FUdnVDIC11mJpu3XpZCo0rXCe0V9C0rlbUY7RlR5MFc=;
	b=K06iU6CYXSUejDbDK9KEfCMjvR1Ho7ZqN+z2WLqyuSu0x6ZnCbkP1I2rzj5V3Vwnyl9t
	 D8Gxf2XJ5BKqTCnk/f7EUBVfNFZchUakRHaGE5EiSNwfs/A9RerC+wYsuCmGxftmCoROQ
	 Guq1jUDxNEYjkLVwUWbvRd1r6VZlZVLhZKSYflAPhnT81FssrDFJJ3RX22hJ+4pIkgINZ
	 jH2PQvdSlm76yFTse7NJx0luPR9AHhODNT+UZvPH4ft+IrbdP9VoWiw0EWv/WhcW7phj5
	 Vo+Nddvuz5dv3Iv1ha+ijQv3J5DiSEQB9n/PcVwE5i0ac31H9j6vNolAhDQ7Or7VI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SgSTJRWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBDF606A320;
	Wed, 16 Dec 2026 15:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SgSTJRWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3831F00936;
	Wed, 16 Dec 2026 15:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436009;
	bh=FUdnVDIC11mJpu3XpZCo0rXCe0V9C0rlbUY7RlR5MFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SgSTJRWKe/3QKArtleWCBvn56fHpxFNcYYpOkuxZVlpP6abRtCtywsmdE1/2+Jh++
	 w05f1PakoqsGUXIhFP4PzQoJkaHfX+gpqnlyNIM+/d/KJlvBycAo8B8CJ9GL8/zESX
	 Njqtx2Sz1tkwCySiqrWd1XcOCfIOtUW6/zT6CHas=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0865/1124] Input: applespi - disable touchpad registration work on removal
Date: Wed, 16 Dec 2026 15:50:06 +0100
Message-ID: <20261216145404.507338404@linuxfoundation.org>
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

commit 22b19cf2f74af7e7135d2421b85c63b69bca3d3b upstream.

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/applespi.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1821,6 +1821,7 @@ static void applespi_remove(struct spi_d
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	disable_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }


