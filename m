Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388295;
	b=NW/x3vC7eo4Pew2gJwscyzUo0/Ws2XQhL0b9nobV5sNGAu58XOHsHsSmPxHsvUVJ5TZT
	 KjDeuB72YONnimsAOY5IBk+Ul3y3V6/v4268dNJcBupsG4W6LOB/88RhgMJ+SshGVsweu
	 J4XS3FECva/rJurQkD7VtbfE9vl8Hh4mr9w36Gs2hrXmE0Zi2CFcBY08IOp1cUCn8pdxn
	 fIQc/otujPEQeZyVnnAQYCWdSiIkdPIpBR1tZ3cyAGcHbyvu1r3VysLCItUrzckp71z/V
	 s0CBhRRapBXNRKndMrg3of9xPr2SgODw86Db0FdvU4gZBgJW2vTm7O6ZcoaqhF/z6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=slqoWOBp+maqpamQTEylj+0ULIW8ItatKiqD2oC8xFs=;
	b=GJQrNXASu62206au/PRZvskhTzcwOkXqgnjWmpsuRIxZ5a8G9lhRwKZ3eSoyzhQWkqpF
	 LDZ6gVj0/Kii8C9q6V3YNCRRbJNmmEkHa+jv1BKZ/D7pQXCljs2EZguyXf+KAMXnBOYWG
	 HbDB+ASj69W4aUsC70CD0woO7WER77bbJjHjXQGR2c8+2ygPeRXcCNAJnMDDAZ7FCS+/C
	 osdIkgNESVBHRT3U0MCWqiQMJ7/P4thp5b/JEqTpK6l/+d7LBq2SdMw4Cts52QeN+NwwS
	 BhaViDECcQzeahbmWHSQwJ/pGF03IcLGJc/O5wIz9Om5d2lSykG+f2SAfi8NjSTQngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0lg+/Jit";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D0F606A680;
	Fri,  4 Dec 2026 12:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lg+/Jit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543B41F000C2;
	Fri,  4 Dec 2026 12:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388294;
	bh=slqoWOBp+maqpamQTEylj+0ULIW8ItatKiqD2oC8xFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0lg+/Jit63J/i439tMJ8G9thBxG+7INDbQfkX0SQ2nvT+Ta/UZoBxSf6KC+RPflAM
	 kuo6l3IW+xS3BKqNTnQo3RgH5RkxBHf5hdFCwaY2L7Xk5vd9Xrd/w1ChPuZ3VbVPRF
	 v8AopBoTAYwkO9YiFJ7XVRIcM1Y4jItqIAx69VfE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+4b232570d625662eaab4@syzkaller.appspotmail.com,
	Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0560/1059] dm crypt: fix use of uninitialized percpu_counter in ctr error path
Date: Fri,  4 Dec 2026 19:01:31 +0900
Message-ID: <20261204100658.682396000@linuxfoundation.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

commit 8ba1ade3e6b595b9091040feaa3341d7e45ba95d upstream.

If percpu_counter_init() fails in crypt_ctr() (e.g. when the
underlying percpu allocation fails under memory pressure or fault
injection), the error path jumps to "bad", which calls
crypt_dtr().  crypt_dtr() then evaluates
WARN_ON(percpu_counter_sum(&cc->n_allocated_pages) != 0) and calls
percpu_counter_destroy() on a counter that was never initialized,
because __percpu_counter_init_many() returns -ENOMEM before
calling raw_spin_lock_init() on fbc->lock.

With lockdep enabled this triggers "INFO: trying to register
non-static key" in __percpu_counter_sum(), as reported by syzbot.
The console additionally shows "crypt: Unknown error (-ENOMEM)"
because this failure path sets no ti->error.

Move percpu_counter_init() to right after the allocation of cc,
before ti->private is set and before any "goto bad" can happen.
On failure, set ti->error and free cc directly, so that
crypt_dtr() is only ever called with an initialized counter.

Reported-by: syzbot+4b232570d625662eaab4@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=4b232570d625662eaab4
Fixes: 5059353df86e ("dm crypt: limit the number of allocated pages")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-crypt.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -3218,6 +3218,14 @@ static int crypt_ctr(struct dm_target *t
 		ti->error = "Cannot allocate encryption context";
 		return -ENOMEM;
 	}
+
+	ret = percpu_counter_init(&cc->n_allocated_pages, 0, GFP_KERNEL);
+	if (ret < 0) {
+		ti->error = "Cannot initialize page counter";
+		kfree_sensitive(cc);
+		return ret;
+	}
+
 	cc->key_size = key_size;
 	cc->sector_size = (1 << SECTOR_SHIFT);
 	cc->sector_shift = 0;
@@ -3229,10 +3237,6 @@ static int crypt_ctr(struct dm_target *t
 	crypt_calculate_pages_per_client();
 	spin_unlock(&dm_crypt_clients_lock);
 
-	ret = percpu_counter_init(&cc->n_allocated_pages, 0, GFP_KERNEL);
-	if (ret < 0)
-		goto bad;
-
 	/* Optional parameters need to be read before cipher constructor */
 	if (argc > 5) {
 		ret = crypt_ctr_optional(ti, argc - 5, &argv[5]);


