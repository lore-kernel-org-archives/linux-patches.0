Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869785;
	b=AJD8NLvfmCqhfDFCkJQkocIfPxf4GS6v4WmsaOrW3WqVEdpxOXD8129LCOWb34MXV/Pz
	 g9x2nK0/FoDyYxjby1lrXYXCyWpmIZJm3FB8vo/Ojr/ytC6lEPvzdBB/yeyT8cRbCBZks
	 DObdL0Mgxso0cdj1Fiki4FaAzxmtE9Sf4baY0y3XD3NSNzc/WpDTFbtXrpZYHJMURvsOb
	 HmSnkf6gdM+osH2MwJSz/XK9JD6WDah1ii+T8HQG5SHTcgLlTUVYP67+uATBBjQNmxcMX
	 VX4hodQsr9O0sIVLrCvpnK9gLc/FpfXzt6ipvL1EhYVCfcH6NPpxMwnFrmd3P04ZOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OSVZF5b2SumfMotV91KcKpca6SFVyzsrDLf9anstjzw=;
	b=jPfRF6nCZC09kPcRVCtCjsy0NCFNOaI4cSplZidZz6A/nRS7jd31AQpLAEY4ZMziJvHd
	 xtKXZ3UP6PGcZPyT95DSOPuD8Rx2dg3TMoNAPOMIn38LoxXgf5fNQ92uD23A/I7QHO6xj
	 ftNK2GqcgRMt90BZCxruC37/mzzdmvXAG+w0MK2TN3U6kx3EtH+qEpc8YwDY90l5ntruS
	 XM3d614qSowUsZyTAJzNHg0241tTo6OGzbRhyxEQu8H1BgVmHMwEOJbs3Y3I2WSpBN1kN
	 zjzNky/+M4O4vXvpKvQcYFWBPOP8yPWoyhoGODIa5uGpZ8OHG+bDdvFWzGw1Tl/vK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jrN4Wr49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B73606A31A;
	Mon, 21 Dec 2026 16:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jrN4Wr49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F282E1F000D9;
	Mon, 21 Dec 2026 16:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869785;
	bh=OSVZF5b2SumfMotV91KcKpca6SFVyzsrDLf9anstjzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jrN4Wr49xm2628omUmk5vbRWSqRNBKaH+L7DAQ2qwYaPOzrm/zmOtRzX8dSFW1O9m
	 2usCgbaDceLF6X8LKAtRrUgDXxbWWuoMZ89F0CjWMtGZxe4ho+jK/qtYzsGLX7Xyqj
	 ovi+iyLUGq1knlHCGGSt4wP2LU9PS6ScpRmQk10s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 130/336] tun/tap: clear the socket file pointer under sk_callback_lock
Date: Mon, 21 Dec 2026 16:51:11 +0100
Message-ID: <20261221155106.359117568@linuxfoundation.org>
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

Commits 14eed1b19c66 ("tun: clear the socket file pointer on release to
fix a struct file UAF") and 602cf8a57e5b ("tap: clear the socket file
pointer on release to fix a struct file UAF") were backported as they
are in mainline. Both say that trees before v7.1 need the clear to be
done under sk_callback_lock, which the netfilter readers still take
there.

In this tree those readers, nfqnl_put_sk_uidgid() for one, test
sk->sk_socket->file and then load it again to use it, all under
read_lock_bh(&sk->sk_callback_lock). A release that clears the pointer
between the two loads makes them dereference NULL.

Take sk_callback_lock for writing around the clear in tun_chr_close()
and tap_release().

Fixes: 2857c57c0c3c ("tun: clear the socket file pointer on release to fix a struct file UAF")
Fixes: 6f76b5a97628 ("tap: clear the socket file pointer on release to fix a struct file UAF")
Reported-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Closes: https://lore.kernel.org/stable/819a1cda-e7bb-4c40-be7a-91858e0922f8@oracle.com/
Closes: https://lore.kernel.org/stable/800f9967-9fdf-471b-b394-51b5aa4b7101@oracle.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tap.c |    2 ++
 drivers/net/tun.c |    2 ++
 2 files changed, 4 insertions(+)

--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -518,7 +518,9 @@ static int tap_release(struct inode *ino
 {
 	struct tap_queue *q = file->private_data;
 
+	write_lock_bh(&q->sk.sk_callback_lock);
 	WRITE_ONCE(q->sock.file, NULL);
+	write_unlock_bh(&q->sk.sk_callback_lock);
 	tap_put_queue(q);
 	return 0;
 }
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3540,7 +3540,9 @@ static int tun_chr_close(struct inode *i
 {
 	struct tun_file *tfile = file->private_data;
 
+	write_lock_bh(&tfile->sk.sk_callback_lock);
 	WRITE_ONCE(tfile->socket.file, NULL);
+	write_unlock_bh(&tfile->sk.sk_callback_lock);
 	tun_detach(tfile, true);
 
 	return 0;


