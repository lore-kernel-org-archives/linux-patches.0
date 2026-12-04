Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385579;
	b=Tu6mvvaO89AyBwnfrDfwycLC5E26d9sbVRjzrwROFB/JdwVeFG05rGn7oaU+SX5/H1ze
	 S6EfwP7ugTiH2Q1gfFvCvQTVBB7++uxpROYw8srEOJ+vpWClVQ+HXnzxzpYkQL0KlvN74
	 FvkutHADrkaqE6E625EzgzDKhgEU6v5CNaU2y3mJzEMvZBnBcLX0RZ4USjzA5HMi6yUyR
	 tZ+VIm/GpPGi/p1uZFs2BEeKsSNjEf7nX4FAanTe7vLfqW/hMOTGmFmudrljaG/h/OsoO
	 0Y2c7kT7KZLs3u0YLy79m3GeLRpQV294GQ0L4g2J3dA3w8biet0DaAkK6ZGdjtyU7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R3K8Gi4nlmieFY1ZXI1viBn0aYC49aiBFTzWIgLrH0E=;
	b=kEdHY4BEmgLGyhttnE1YH7Bd18/10M4+J4L/oRjLTVHoaBVjRfBP5bZlVcYL6zRdLOtd
	 QNZZs6bqq1w/zss+jJ5eIY6sO70xd83p/ZrV3Iuskrcf+77LYUonh4sJhre403EjOyg9N
	 25wpJGywpmDV1MAbVdqQ8GHnCWfHrnuyrXHbEsVwwNeIzsX+wV/QqswQ1pL4sfau0zTKn
	 CQIdnXRLy498nrueyWEaoAz5M9fnkD2FL4Eyn8Uy5ZJC235lmmyIFwlDObxwLjdEQoRvi
	 EslAA/ka/Mk1zaeNTPGK4y5d1tcxAS4tZda9ZlAvDv7bO8S/P286+ZG0zNpv4HaKtFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=08YyTHl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F6C606A322;
	Fri,  4 Dec 2026 11:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=08YyTHl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A3F1F000CE;
	Fri,  4 Dec 2026 11:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385579;
	bh=R3K8Gi4nlmieFY1ZXI1viBn0aYC49aiBFTzWIgLrH0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=08YyTHl5iAYwq+ytXrHuD+W6njp9le/Q7enpXHzYEJ/AlPRrPnLvSdAyN1hJCZKYa
	 SaK598pk72KIRcpUcVGWSVoI+1tnMuH21CbuWqZt06H+R1BnrKDAcxkF4+stFjGEe2
	 PSXoJUGeQGIwW5oEiqfsoD2ETlp7jHHkAGgoDMXs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.6 0607/1167] dm-sysfs: fix misbehavior if kobject_init_and_add fails
Date: Fri,  4 Dec 2026 19:00:34 +0900
Message-ID: <20261204100717.873126363@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit 406d576cc457203cf86eac7f17839b2efec81db4 upstream.

If kobject_init_and_add fails, we must call kobject_put (see the comment
at kobject_init_and_add).

Before calling kobject_init_and_add, we must zero the kobject (see
https://lwn.net/Articles/52085/). If the first call to dm_sysfs_init
failed, it may be called again, and that second call would see an
uninitialized kobject.

Cc: stable@vger.kernel.org
Fixes: 784aae735d9b ("dm: add name and uuid to sysfs")
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Reported-by: Wentao Liang <vulab@iscas.ac.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-sysfs.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/md/dm-sysfs.c
+++ b/drivers/md/dm-sysfs.c
@@ -132,9 +132,20 @@ static const struct kobj_type dm_ktype =
  */
 int dm_sysfs_init(struct mapped_device *md)
 {
-	return kobject_init_and_add(dm_kobject(md), &dm_ktype,
-				    &disk_to_dev(dm_disk(md))->kobj,
-				    "%s", "dm");
+	struct kobject *kobj = dm_kobject(md);
+	int r;
+
+	/* The kobject must be zeroed before calling kobject_init */
+	memset(kobj, 0, sizeof(struct kobject));
+	r = kobject_init_and_add(kobj, &dm_ktype,
+				 &disk_to_dev(dm_disk(md))->kobj,
+				 "%s", "dm");
+	if (unlikely(r)) {
+		/* Weird semantics - we must call kobject_put on failure */
+		dm_sysfs_exit(md);
+		return r;
+	}
+	return 0;
 }
 
 /*


