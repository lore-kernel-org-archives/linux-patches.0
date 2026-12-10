Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917430;
	b=OXTOflmMR6HAXAW0FqcNGPSf4BUfgAtnCcAhgnpmUTusBr56FoDYU0H0Lwh2OiDfIkLD
	 gt0bNRn2X1OGsUj4YWS1n55xO87oBji+aG3fxa3yQxtiaAz2yEKcyC4LluiN/oXwhcsug
	 MHfoC/7ykCrojqBiztBTcrb31v6srjmrMKVR4B5scSuqCv5H8oL8o7Of8vZR4UIP4OVYR
	 evT1SEU4ySKdUnwMjiaBtoNlBHhRqBjkWlR/8shj6whSBeUKHQme5OJ8oQhqeqRBtXlvm
	 Zw1kEFSN4H5kv5wo27voaF4Ifh+fR7eG3QTnJhNRdW8Wl6pnmwdG/++uKQy2VRBxVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yATpiSSYAPP6oWMZMP9CzoFDYHNUWJNGGpYxkseK9ho=;
	b=drYWigJcGuSrk9+c5Ou9wmdp0IEF27ylPG+rbE2u1D0x947QqAn0Vwh49CGU+fnp/75G
	 rmKBVXR7Jab9aSNLUqBe8GbeLNvT4wy1EzA8ahaNybfRyX3rssrmF9wihvU5GEfc/wzz/
	 kseLjAnj4SjO2R1DEQU2sfI2Ng9yhSpORlONWg0r+Dgltb4iJPj/IzCRnBhnDKrHQOv6u
	 gcdPOnuaFz/gMkohBMd4V6IE/Kcu85N99VbTyeFKygSleNt8mU63TsUrBcjV1lkt8yWAm
	 UyQcPjNIk5wFqnF5pkLUvv8kQeAO3hqwlrIt+r798MPPjw3DAc4x6WDkSVjHHQn+mYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iRLKFdsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9046A606A336;
	Thu, 10 Dec 2026 15:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iRLKFdsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40031F00A14;
	Thu, 10 Dec 2026 15:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917430;
	bh=yATpiSSYAPP6oWMZMP9CzoFDYHNUWJNGGpYxkseK9ho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iRLKFdsjZkHIp39TzwqMbSrPKfAvF+1rnWUmVryiZyNrtYkUJT/YuWIpZFEgaQSXc
	 Lz/dB33O+89PwMaNRpxeDNEJJd9Wr/pzxL/h+Me5VuzYMLPwaA6GHq1MWdwM47bL/s
	 DlEL7uHSE8vXHWDJLSOrinzFXW9Nz0ajRncbchU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 225/443] vhost-vdpa: initialize state before publishing cdev
Date: Thu, 10 Dec 2026 14:37:08 +0100
Message-ID: <20261210134026.124049223@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit 4b03d1e7f13613af708441a061556de99891a516 ]

Initialize the completion and as hash buckets before cdev_device_add()
makes the device accessible.

Fixes: 4c8cf31885f6 ("vhost: introduce vDPA-based backend")
Assisted-by: OpenAI-Codex:GPT-5.6
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261011-fix-null-pointer-in-vhost_vdpa_release-v2-1-66ba929971ce@gmail.com>
[ sashal: Dropped the spin_lock_init(&v->config_lock) context line from the atomic_set(&v->opened, ...) hunk, since this tree has no config_lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vdpa.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index c783341fdc457..9a19730de85d3 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1471,7 +1471,7 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
 		return minor;
 	}
 
-	atomic_set(&v->opened, 0);
+	atomic_set(&v->opened, 1);
 	v->minor = minor;
 	v->vdpa = vdpa;
 	v->nvqs = vdpa->nvqs;
@@ -1494,16 +1494,17 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
 
 	cdev_init(&v->cdev, &vhost_vdpa_fops);
 	v->cdev.owner = THIS_MODULE;
+	init_completion(&v->completion);
+	for (i = 0; i < VHOST_VDPA_IOTLB_BUCKETS; i++)
+		INIT_HLIST_HEAD(&v->as[i]);
 
 	r = cdev_device_add(&v->cdev, &v->dev);
 	if (r)
 		goto err;
 
-	init_completion(&v->completion);
 	vdpa_set_drvdata(vdpa, v);
 
-	for (i = 0; i < VHOST_VDPA_IOTLB_BUCKETS; i++)
-		INIT_HLIST_HEAD(&v->as[i]);
+	atomic_set_release(&v->opened, 0);
 
 	return 0;
 
-- 
2.53.0



