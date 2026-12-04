Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386709;
	b=Bz7m1AAZDN9iks9YnAmoA7z8vkKgz0MT2Ldbe5sYYVLezoJlCFAJCtYqYArDYBqowjtL
	 9caADfIPuf1dC6d6zh1Hs0XNCDYrm2ZWRLYDrzDaJW/Xp8U2zDj+5hMhLE1W9sf7ulDXI
	 6uGM6VqAQskAin//0AbqwTAqIPfG5sZLZvUorM/RB04b8cRRIEQSpfphA5R5iAKxJ+kNi
	 dzGCXGzKG6XPaZn/actpPpY1FgvuldlvDxFMJFk1O3Y8tS8shlo79YiSJ1qbRJhWBR9s8
	 kwAnlj2N/mHY8l59tKN9YYhR31S0Y6SrCYNaDDxdQwwYLXmXWapmvVos2UdxoJoBMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bt+ELmOilu6OwpGI/caBE86hn3JxAn/RQxtx8qxmWUw=;
	b=mYPqHDmrBqkvfKUS/824dY6+LToJ5jGHM25ye941RQRbJneX+gZl+rpif9LVQ/xb5Bg4
	 JEFpstreR6KvtsrTKxvFiEPm8Lk4D6v6oBEzfHlDIoQ/4L6VVQ798NdoZ9eDeNVkPq8s4
	 6fO1yqW+YGDg20W7M+jAHm0qUqmuVXAqHaLnZW/6nh3aSY02pz9z1UP3PzSt4SNNMMxbq
	 b5EdYG2hNLHzUJwmZoxqj5609MD251nFMSgUuzI40FdiOqfdW9EhUwGN8qL+Bimg/FKA+
	 kHDX9a91lskAByvNpVsW32s+4CJIiKdrhBJtQnVImdt+pOvwEjSaVMcXGYYFNrf2eCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ig6Vh0ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD41E606A322;
	Fri,  4 Dec 2026 12:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ig6Vh0ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31D71F000CE;
	Fri,  4 Dec 2026 12:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386709;
	bh=bt+ELmOilu6OwpGI/caBE86hn3JxAn/RQxtx8qxmWUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ig6Vh0ruKrzNEMmbkYSjG0E0XeUTVG9sLtrKcIQBFhihnqU/SbuNH4rEtynmYo5dP
	 BYwHZ6bKsLyVVUa7sbKlg6e/7B9rHCiPXZAwDnCBMyYQLQdUhd1n54Nq90r+MUh/Ah
	 6skyhKbuFbm1Y5en9ee6F9audM+GySqkwf6pysBc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Jiale Yao <yaojiale02@163.com>,
	Heiko Carstens <hca@linux.ibm.com>
Subject: [PATCH 6.6 1081/1167] s390/dcssblk: Initialize device semaphore before sysfs registration
Date: Fri,  4 Dec 2026 19:08:28 +0900
Message-ID: <20261204100730.348634897@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -1005,7 +1005,6 @@ dcssblk_init(void)
 	if (rc < 0)
 		goto out_root;
 	dcssblk_major = rc;
-	init_rwsem(&dcssblk_devices_sem);
 
 	dcssblk_check_params();
 	return 0;


