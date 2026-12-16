Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436431;
	b=qEk+0PtdyqJEl/wx+T4Q/eL+GeCHoDFC875gIaGUJGPrf+UXP4KuTG8OYVbckQnen2Or
	 wWvsLzL6PNiPiviciXztdxKW0Gr5VX5vs871wtpS9txjv6DB/ycWvIc8xObRIGMYy2o60
	 Y2W2nzGTF6P4t3I/jxRrKhfAW5DBg5qamo/xsJdZ/Eb3J3WBliBTvzZzU8illw5mhT+fv
	 vC7nt0CXIHE++vSL7Xd9N6/3yx01MsA0fsIFRtZRL+HLDihA3vUjResCu9D7VlDtED5PI
	 o9TyLxDMpXpJG056bPSIegNVfhkYvENf6rGJFFFlYiQ/c2wAi7PneuKRe1G/JwSNVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=be3zZqLJ6XEQX4sehiik7Bdbj3xWtZSyaH3PIajwh4Y=;
	b=wsW9rKOG8ctFzIfiD7TjWgBiAAMNkedBxlXAVsTgr3CTRDXMM3makCI3zhnHDrg837Qp
	 jYO+gX86F6CrmJhkpzPQFBTKG6ZTmBYKs7qKkrDJkWkyPzA26v+s8AJNDDuOozIejJ968
	 J7NkEaZOd+UVtQvIfPELDZ0uBvPxRTCR3BWhV3SGeEnAAetyyTKNBZsnu6Nx2YDeiZEBT
	 4aBJnQqGrWHWSPAyp7WRzJUgmnnsPQe8zGdf5DcEJqgNxIxC2zYp5MUVomqMTkMwpIGZc
	 dU7ENofkx9dRtcFH3V8aDazmkszQmdynhwQ1QJ4khSRIrqEDrqUIeZI2I9ku46crl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b5ZwJMiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B33F606A31D;
	Wed, 16 Dec 2026 15:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b5ZwJMiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F7291F01562;
	Wed, 16 Dec 2026 15:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436430;
	bh=be3zZqLJ6XEQX4sehiik7Bdbj3xWtZSyaH3PIajwh4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5ZwJMiP4cPhenXtA1s3tJKPg7dK6p/a+CDRdYp3Tdojt4x3X5nLYBfpHRFTpA9SD
	 ErSMHdUasa3IK+7If3ZUG3sUbRhi9AA8/OxRdqeEpAbKjD/DegXpgORubPdbn/Sya1
	 fbq9LBGrJG/HtSVey9prZaVhE8wCDtNSW4aDgAkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1052/1124] smb: smbdirect: wake up the credit waiters after a failed send
Date: Wed, 16 Dec 2026 15:53:13 +0100
Message-ID: <20261216145409.134606969@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

commit d167078375a6fb51072b689f8537d5eb9abe9267 upstream.

The error paths of smbdirect_connection_send_single_iter() give back
the send, local and batch credits without waking up the waiters on
sc->send_io.{credits,lcredits,bcredits}.wait_queue, so other senders
and the immediate send work can sleep while credits are available,
until something else wakes them up.

It also gives back the batch credit of a batch of the caller and
clears batch->credit, so smbdirect_connection_send_batch_abort()
doesn't see it and doesn't wake up the waiters either, and the credit
can be used for another PDU while the aborted one is still in the
batch.

Wake up the waiters, like smbdirect_connection_send_batch_abort()
does, and leave the batch credit of a batch of the caller to
smbdirect_connection_send_batch_abort() or
smbdirect_connection_send_batch_flush().

Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a2180487-c0d3-4f9a-92d7-208e032dd966
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/connection.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1265,11 +1265,21 @@ err:
 flush_failed:
 alloc_failed:
 	atomic_inc(&sc->send_io.credits.count);
+	wake_up(&sc->send_io.credits.wait_queue);
 credit_failed:
 	atomic_inc(&sc->send_io.lcredits.count);
+	wake_up(&sc->send_io.lcredits.wait_queue);
 lcredit_failed:
-	atomic_add(batch->credit, &sc->send_io.bcredits.count);
-	batch->credit = 0;
+	/*
+	 * The batch credit of a batch of the caller is given back by
+	 * smbdirect_connection_send_batch_abort() or
+	 * smbdirect_connection_send_batch_flush().
+	 */
+	if (batch == &_batch && batch->credit) {
+		atomic_add(batch->credit, &sc->send_io.bcredits.count);
+		batch->credit = 0;
+		wake_up(&sc->send_io.bcredits.wait_queue);
+	}
 bcredit_failed:
 	return ret;
 }


