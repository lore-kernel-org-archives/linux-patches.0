Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913879;
	b=vviN8pPMg7YdJ8dILPdeX5gwZlHgKsBoogX04gG4DuzJpxiHVmXmq8VgruzXopjApK0W
	 o9IEHnd0J1Xwlfs6qsGpJk4xjYgqWMMd4gttyFf6+xUEX4gGa5CaNx7ptvgZkJav7RyHX
	 FbWii1G1Hr/gvcWnplDmhtapbD6Oyu1aKLsojar3wvmK611826Ssdb0kDxp1B/0Ve5Jv+
	 t6nBjQGk+a2qtwJdoVwbyD0zKgtY23on1s4jcLDym0tsv/stGAApaklkIc4pNk+v/BZMF
	 uJlJvwsAkMw4567bmQIQvqrSNhncFov+zNoVFQiyynHJexy4bf5Ck/LS3a76GKUrVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PzJbaKgMmNrjbC2lvjsKupEu3mtlZxMQ+TZMal8sLFg=;
	b=EwIjGZr2u7HrQ9+qJbdo1DsUe1b4vQiKqzT5QCk7JPw5f4zfI0UEaTaYTtfjxt/C4AR4
	 rOpl0QcWu2XMsUM9CXcxu2Y2FxSPJCe063MRmdKB/I3nIJM9wAlc+0VDJzJSxzg0pPzAq
	 RewahKhGdfokB4Y9TQ0/d6Uk2tB8nm6pLHfMexw889poF/JULwa2ezZ1WKVduWTMX64KF
	 b6KVlV7N83SI5x1PvsfxjGmm+ZzXgNjY8UncWLuvafTJIdavoSV7Rn4CfF947FDNEaMEb
	 SFEZKn6oukPnizz2Vv6RXSVckpsu0g3gDc0xiUP6wup36tfuj8oZwxWN2vQzld4ztKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v1MCneKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBA6606A31D;
	Thu, 10 Dec 2026 14:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v1MCneKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E8C1F00A1C;
	Thu, 10 Dec 2026 14:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913879;
	bh=PzJbaKgMmNrjbC2lvjsKupEu3mtlZxMQ+TZMal8sLFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v1MCneKRJRgtJC4Eg/KUxNqrwqXgPww7F9vGBRDNgVUzAjYLJCse7ThfPMODeZWno
	 LSVnn6Q05hsBUQ4F7HME4i4f6rf/QblnSrHA1Ycsv/J5iO8r9AJnBVqIw0xFQm923B
	 3kvh+TkIEKtf9rcPXFC5pZb2p+SaQ7dd1P7a2gns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ozgun kultekin <ozgunkultekin@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 069/592] smb: client: do not let the server grow a write subrequest
Date: Thu, 10 Dec 2026 14:32:20 +0100
Message-ID: <20261210134034.149748423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: ozgun kultekin <ozgunkultekin@gmail.com>

[ Upstream commit f834c81f108f8bdb0e3aa8375a536fb6dda56c70 ]

smb2_writev_callback() takes the byte count from the SMB2 WRITE
response, masks it with 0xFFFF if it is larger than the request (for
old OS/2 servers), and then copies it into wdata->subreq.len.  A server
can return a count that is still larger than the request after the
mask, for example 0x8002 for a 5-byte write or 0xFFFF for a 4 KiB
write, and the subrequest then covers data that was never sent.

netfs uses the subrequest length to decide how far the write collector
may advance.  With a grown subrequest the collector moves collected_to
past the data that was issued: netfs_writeback_unlock_folios() walks
folio_queue slots that were never filled, and
rolling_buffer_delete_spent() frees folio_queue segments that later
in-flight subrequests still use.  This is a use-after-free that a
malicious or broken server triggers from an ordinary write:

  BUG: KASAN: slab-use-after-free in netfs_limit_iter+0xed4/0x1040
  Read of size 1 at addr ff11000010561511 by task kworker/u8:4/63
  Workqueue: events_unbound netfs_write_collection_worker
   netfs_limit_iter+0xed4/0x1040
   netfs_retry_writes+0x1410/0x1e90
   netfs_write_collection+0x2647/0x3880
   netfs_write_collection_worker+0x1cd/0x3e0
  Allocated by task 141:
   netfs_folioq_alloc+0x39a/0x470
   rolling_buffer_init+0x29/0xc0
   netfs_create_write_req+0x12f/0x840
  Freed by task 42:
   rolling_buffer_delete_spent+0xb1/0x220
   netfs_write_collection+0x1f62/0x3880

Never change the subrequest length from the response.  If the count is
still larger than the request after the mask, fail the write with -EIO
and record it with a new write_overlarge trace point, like the read
path does with read_overlarge.  A short count still returns -ENOSPC as
before.

The folio_queue form of the use-after-free exists since
commit cd0277ed0c18 ("netfs: Use new folio_queue data type and
iterator instead of xarray iter").

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Signed-off-by: ozgun kultekin <ozgunkultekin@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Replaced smb_EIO2() trace call with plain -EIO, dropped the trace.h hunk, and kept the older write-completion tail (wdata->result = -ENOSPC) instead of the newer restructured form. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2pdu.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 19d3de220e394..c8d273cb3fb1d 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4964,12 +4964,20 @@ smb2_writev_callback(struct mid_q_entry *mid)
 		if (written > wdata->subreq.len)
 			written &= 0xFFFF;
 
+		/*
+		 * The server must not report more bytes than were sent.  netfs
+		 * uses the subrequest length to work out which folios this
+		 * write has finished with, so it must not be changed here.
+		 */
+		if (written > wdata->subreq.len) {
+			result = -EIO;
+			break;
+		}
+
 		cifs_stats_bytes_written(tcon, written);
 
 		if (written < wdata->subreq.len)
 			wdata->result = -ENOSPC;
-		else
-			wdata->subreq.len = written;
 		break;
 	case MID_REQUEST_SUBMITTED:
 	case MID_RETRY_NEEDED:
-- 
2.53.0



