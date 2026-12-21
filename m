Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870112;
	b=qk3aF1J0rEZTT2+s7brrxJQfw0dFQjw9Pb/HZ94todlqjfXjlFwXNM+E+05S0XrHULV1
	 HDFZWDY6Lni0rYVSNl+U0rn+YU2MWccFWW6OesQjOI/XEJc9uQECAoDbi/l50pZX3XHfo
	 hwbNqpiRVZtmwrGe65K2GMEJPB96lftfNT4qjifjbwKoKnfwzPdw0FlUHt3GL4VsWRCmr
	 S7ErC3idgzwnJR6NKiQfKWcdUy4ggaTSG8jI+QRcvF7wDZcYVg/jUWRpDoHa/H3h1iSy7
	 pQaiTCuQRM0lO27VBicOo41JGTrcc00DV52c5M+U69HBaJrZJap3Nbmg1QGGeMJSZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gu56GMWyq2w8Y5wQ2CTDlVQSs9rHrCbWpiH5BrCEyT8=;
	b=3mGvS2j4SmZ2gHqYyXsc1Y6opd3dY1HukOfLWnI0NIeb3aVmO6mQ6c9VtLf3QOvHOlwl
	 hSXtnSWwsdCYPCaqg0DFy/05FBBtRcemZ6G+uucDmKLjEs7Tm8yDJZkEp7K/w59jzfU3g
	 D9zKiBDSxltsiJB+El8o5KBqQDUodQ5y+ZVym5PJJCghHwklWmO1uBP7bDHCfB6n97Rc6
	 XajiTcXeWhBX7UhYaYLfC5SjoVqL8v3qGKG5CVGV/PfCMvVWHU/6fbYAx142wvZFgGBWj
	 QxmOBXwBJ120gQ6OsFC/jN+AyKUVy8yQa+kd9CUyfFrj/YJ7sW+g3T1Vl32NV+14w1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iMjw9EB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A663E606A684;
	Mon, 21 Dec 2026 16:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iMjw9EB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 140A01F000D9;
	Mon, 21 Dec 2026 16:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870112;
	bh=Gu56GMWyq2w8Y5wQ2CTDlVQSs9rHrCbWpiH5BrCEyT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iMjw9EB5cjwQ4YI7lJL9wgQ5nN8kowaXJh+eU/l7vM2t5Y8hra1jqYpdHbyB8cE6+
	 c82JE7+hoNPuzegHqYLK7W3hyg+TqxqR5mQ9E2zp7+x9fLzrbD2VZKpReREqfAhG/s
	 DOHYfk5bJW6zfUwjbjR2v/6pYgP0LdEw9ZPK8hjk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 305/336] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Mon, 21 Dec 2026 16:54:06 +0100
Message-ID: <20261221155110.465603465@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit 1624c4127d3a9e846cd1fbf5afcfc48b90453461 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/crypto/zcrypt_api.c |   17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -530,17 +530,14 @@ static int zcrypt_open(struct inode *ino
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


