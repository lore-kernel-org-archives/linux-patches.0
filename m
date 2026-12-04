Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388305;
	b=Lp5UxZd7LTO7KV0IxtQS+sl5b57oMh0TITbhj1RQ6jGqZ7alG93UYjg6mL2hT2Oo4ohy
	 dfLeFg6ocf1K+kN5mcxBmSgh6f7T/Em6AjclxuwBYf+CzpcOyIm7H9uqMN1fERqD3TFrU
	 qsTMTwT9O0aOtorVT0GWKW+fTATFklZxIob01c5HKKxtTVa1KWX3OK+QaQae3tCeGUha7
	 CzCk0LZKLxFNinw7/XfUbX2cxJCfPcLTwneH0J/Vm95uLW58lRGpIfEPNDxz+bbmxSyf0
	 GSOLbeHmbzbvvvEn4PNvG5YF0um4NnIAHBLDg8PjQCIVZVxZfi55lDIMzvB0j/Cs9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckzbJsD45ltXJCB0T3tnx+kazhjFQeKadLQUmt9TuDc=;
	b=T0yNvsXQyUxjKIFye8WEvR7PeSF3jPcwg8v9jHcuAf1qTxtUPt4rTxPSv44QTWC42rCO
	 MNR/KAzzj2lmkIMr5KK0dNqOBcFOKc4gLZ7LEP+LdlCtB0TxvFdjBAQc9oc0lrvqd482A
	 blvWOY0VBH2kp5cByM9DbpLZKnV78aWmA+KfIioUyTS3kEfXyAxg3NBqj3rdsn3a4AbHu
	 udUUtO0TdE1uEYxpZkqzSl1pQf9MPnTbbaPegtRLP/AIDxFKFBctTuOuKc+NVHa5szhUM
	 l7bJmlfZYgh5uSYjPU+lcmZ0a2fiM3n0YzkIZIKF1FJ/fxF5VtdbL8gzKyde7ywms+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VEG+LmE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA0D606A332;
	Fri,  4 Dec 2026 12:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VEG+LmE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780C51F000CE;
	Fri,  4 Dec 2026 12:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388304;
	bh=ckzbJsD45ltXJCB0T3tnx+kazhjFQeKadLQUmt9TuDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEG+LmE/FiH7UlZyGWnW2bjIPyLRnRNwaGNT6zfeENeNHM+mXvJ4ccmm+/ycV0KVQ
	 ZuadZZ9psW8E3bYmDW9KbORTmMZBj/bhsZOjj2L8zC3IiaK/boBpilBbW6xlorVL3F
	 3jBkS/F1u1jEmtNbkIGWRq5nVz7vxgrVkOiZ1nEQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.1 0564/1059] dm-sysfs: fix misbehavior if kobject_init_and_add fails
Date: Fri,  4 Dec 2026 19:01:35 +0900
Message-ID: <20261204100658.776685645@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
@@ -131,9 +131,20 @@ static struct kobj_type dm_ktype = {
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


