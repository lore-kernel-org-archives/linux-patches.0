Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381154;
	b=yu5H1xc3vsMzKOTnIRSxav5IdIun7BgKAkhAokckgdyr/IbM9UyVw6EEtp+95yrkEar/
	 YEkMh8TLWaf3fG0P3TD7k7rZqkkZEf23JRkpLGWz1XFIxvKptlNhr/8+VAeXaPSVnjkZA
	 u6bveiNmsLEboPsf69jfRv38rlzhndZ86KLT0zfTR6DSOMW5mVfujYoul/Mveym8agJms
	 63+a/cxM8+BCk7z0rvvOWkK9VVHlpzzB+sASR0vlYQSMRWLj3HirQ2F68rH5RrLxgHJ9N
	 j5IxUOG8FzsZZhNWkqb6zijwKsw4azkd6yvpda2jIpaqjTiAh7d/gdRllhAolK+AB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3YNx0WZ2RSzTTiNyOTiRN2jvKXfNARKyM3ARD/KloM=;
	b=SWgY4D5nQ/lAssByGlMkiSZ76DqWA8a078/y0vDxakRi1tyQ9rt36CePOfjVXgmwGEkb
	 WEILXD1HpfkeuhCrPOsy+2DpXtbnnLUk62Rxx5ZiD4SOFPe2Zp3CIaeTIsJRF1tHnvH6w
	 b6yEgPuvupeCjKgvzpXKgU8MNbWGd1/yMVzGP+6WFlZ0ywfilZUDLDnbxYZB8wh01tOEV
	 3jaNGRs04mA3xKS4KUVW5t04Mv7BGVUOCSCd/CBh8fiNyLWXZxS4HW7KgNTOpFt5PA9OS
	 aie89T/tk98wKdwluxmGWK9xxbLUDEGgu2WBQaG5MSIril4iXuyVmHfPojiZZEIs6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RZ4MpXhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4476606A322;
	Fri,  4 Dec 2026 10:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RZ4MpXhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40741F000C2;
	Fri,  4 Dec 2026 10:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381154;
	bh=a3YNx0WZ2RSzTTiNyOTiRN2jvKXfNARKyM3ARD/KloM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RZ4MpXhYaJn3sjJHpFw7zPQvCgLzAeuxPxxumGu1wx4Y7LSBqJCaLD7VlosjiOSnq
	 RsnmCREg9CRqpgYLD+LEm9GEoTOC6O2vhX5h6NTTdjcvlAqBOJsJEqbQT9pNyWPowD
	 U9SjBGLZ56KuWfA+xMqamtwDx/UubbawKOnOLAAI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jiale Yao <yaojiale02@163.com>,
	Heiko Carstens <hca@linux.ibm.com>
Subject: [PATCH 7.3 583/742] s390/dcssblk: Initialize device semaphore before sysfs registration
Date: Fri,  4 Dec 2026 19:07:27 +0900
Message-ID: <20261204100650.617128000@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit 64ee7f863655e67f26947420516daba4e232675d upstream.

device_create_file() makes the add and remove attributes writable before
the device list semaphore is initialized. A sysfs write racing module
initialization can therefore acquire an uninitialized rwsem.

Initialize the semaphore before registering the root device and its
attributes.

[hca@linux.ibm.com: Use DECLARE_RWSEM() instead of moving init_rwsem()]

Cc: stable@vger.kernel.org
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/block/dcssblk.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/s390/block/dcssblk.c
+++ b/drivers/s390/block/dcssblk.c
@@ -101,7 +101,7 @@ static DEVICE_ATTR(remove, S_IWUSR, NULL
 static struct device *dcssblk_root_dev;
 
 static LIST_HEAD(dcssblk_devices);
-static struct rw_semaphore dcssblk_devices_sem;
+static DECLARE_RWSEM(dcssblk_devices_sem);
 
 /*
  * release function for segment device.
@@ -1026,7 +1026,6 @@ dcssblk_init(void)
 	if (rc < 0)
 		goto out_root;
 	dcssblk_major = rc;
-	init_rwsem(&dcssblk_devices_sem);
 
 	dcssblk_check_params();
 	return 0;


