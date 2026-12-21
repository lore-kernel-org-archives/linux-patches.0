Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868481;
	b=LWckJZ219HiqPUU87fFzLDZ7QE8fQE9vlXLTIzQgLvB2Of9XgO0DptwVNXSCLtIyvas2
	 xfZbygZQ4PEjfJIcLQy15AhpzyzwVw5LXDYqKn15yWMwUpVF8TsLZPTJPWetTogxCE64G
	 465u/YEY1T/GRUidvOlNwvxPwijc7Vr2wE59GKVTXCKhpK619+LkoppcuOjfr0CbhZKMR
	 Wt7koRB/JlK6shH2ywNBtj3S4mlDNxyEppdYYursD15BmvdeudcOfaFvII05agsnUagR7
	 kDo1qcYowceXQbo1JyrHo802BoJznRaZ/W5H6clTWhe6nkoANPLTGXros94tw95M9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JXRZ6+Mn5aa4KUqXojbNbBBOw/XjCHNxBPWxjl31k+0=;
	b=Ox/ilwLqBm83DfV5LitsRkRy+06PHWV8WdU5SyhN+Lk1vbAJpI5eE54P3fm/URYBNZhG
	 7RCzWCDI8QtAlxQZTUzjoSzfRT6wrE2+TCaULaVHeTvzWs7neX4EGwywruwLoSGShNu8H
	 ZaSoeJ4GSwInn8DUGLsqx0qrkIzLwMt91v38rTMTW/fFi040HLrdmpVmCDiDg4/xWn9wt
	 doB/G52lCZ9VrfMRUMsKARnV42gFPJfNpPZS1eAXEj6C4fEsobhJ1tKxHOuFc1JQ+m8fP
	 n7Q+ktFnwtgctjir+zbj4J1YB0OfN9I+Sk5CF4cZCpMGcsnNRmy9bTte22yibsLiiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvWMtgTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2451C606A333;
	Mon, 21 Dec 2026 15:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvWMtgTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720ED1F000E4;
	Mon, 21 Dec 2026 15:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868480;
	bh=JXRZ6+Mn5aa4KUqXojbNbBBOw/XjCHNxBPWxjl31k+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GvWMtgTawVgjdSG5Lvw6eE/sESPWuYB7uBim40mQbtahF4ppEPBaXTj/pQWTO5yTa
	 R1pYY17IGSq1zDTieF8syNg0DTLVQZe0EyDB/TI+5UhxMPDKFkcI0sikHszm4om2Od
	 gX+BgArRcKK7tx4JOakCq0Ja4cwc/P79Ahelyagw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 015/359] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Mon, 21 Dec 2026 16:48:35 +0100
Message-ID: <20261221155106.362090829@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

commit 1624c4127d3a9e846cd1fbf5afcfc48b90453461 upstream.

zcrypt_open() keeps the device reference returned by
find_zcdndev_by_devt() and stores a pointer to that device's permissions
in filp->private_data. zcrypt_release() instead looks the device up
again by its devt and drops two references on the result.

If the original zcdn device is destroyed while the file is open, the
lookup can find no device or a new device using the same minor. The
original reference then leaks. In the latter case the replacement
device also loses a reference it never handed out, which can cause
use-after-free when it is subsequently destroyed.

Recover the originally opened device from filp->private_data and put
only that device. The global ap_perms pointer identifies files for
which zcrypt_open() took no zcdn reference.

Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: Harald Freudenberger <freude@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/crypto/zcrypt_api.c |   17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *ino
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);


