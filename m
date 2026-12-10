Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911933;
	b=dO1KHtd8ucyZsZHfPKaWjDP6nLGIfqSkWYSIPlaLqX8f0H32LiDmaG7cXaOLr9X6Irsu
	 i7P9tWNT11XQQoNuXTR0ZNj4V9UtsFV8GFy+5l0267RPuxqwutC9JS2Rw6siCCxH50etq
	 gE9Vm2S6ZfTsmv0cmXog2dWPEdCt6UEvPzmPhnr/S/HzKCOnJ+NI3otVXKOrQdCKCfgwb
	 xJvs10oILHIcQO0hs5gN3psm5l/7usWR6jql+/giYkyjz5YnmFk2As0ZNyBp4HLyVG/O4
	 5XnmTN+HFVusSfRl18nvirD+5fTPdWArYKOaFQFh/cuc9jr7EXMT6QXIM8BijeVzsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vqCyKqaY/MTH21pHEbhRbkJ2yDzENwJYLebGxKn6gA=;
	b=wYBWCQ/pYivoWyq5/UKfi3K2CKeN1eHuO3+D+zNjfNSb1mj51ki/nTKq4+gw+Y9gzsXX
	 /nKLaeWBGJ/BH90vrPVZv6b7Npp3Hbp+oDDuesLjG4cPn+iyGNdiqV8oyaytIM7+9R5MK
	 zCFUTIBW9P6xKjbZenQhn/+iUou5wBPeVkhbxMA1tsIrsyAPxdFD5X0TrUNid0tZmI/st
	 /YeMpmHdGsOb0qOxPtdIkPHNqC10nIzu5GOT9lZaN3nwuYyzX3KBZv03M/qnLogWcX4fR
	 DnvG7FBoTcJ/lzRogAdYQSMz17T1NDeTkFLx5uvclgH5djNrjLHLQW2/iIrj9xcYCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe8dgV3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C333A606A31D;
	Thu, 10 Dec 2026 14:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xe8dgV3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AC691F0092B;
	Thu, 10 Dec 2026 14:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911933;
	bh=1vqCyKqaY/MTH21pHEbhRbkJ2yDzENwJYLebGxKn6gA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xe8dgV3zKc+oLX+Ba8aiTXqt/wHDii+IAdWGN+CsZ29DPtAYHDDw9sGyvMb+no7hA
	 UKDdCL++CakfjTraeQAHtZHNKpE+qNgX+0XRVj34DmfnC8DNOLorqtSEIsyT70M3ks
	 pIiMBF7pXa/fCCt1mk/th3OdE3cxnWRhKjT36Go0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 6.18 134/588] filemap: prefault writes starting beyond EOF
Date: Thu, 10 Dec 2026 14:33:26 +0100
Message-ID: <20261210134035.522792409@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit 76e1b20670b51a6cb31dc65877fc9a10f06366a2 upstream.

Since prefaulting moved to the slow write path, a buffered write can reach
->write_begin() and ->write_end() before discovering that its source
buffer is unreadable.  Several filesystems can extend i_size in these
callbacks even when no data was copied.  For example, a one-byte pwrite()
at offset 4096 into an empty file can fail with EFAULT but leave a
4096-byte file.

Prefault the source before ->write_begin() when the write position is
beyond EOF, and return EFAULT if no source bytes can be made readable.
Overwrites and appends continue to skip this prefault.  Keep the existing
slow-path faulting for forward progress after a failed atomic copy.

This also leaves intentional zero-length ->write_end() calls used by
generic_cont_expand_simple() unchanged.  As with the previous prefaulting
behavior, a concurrent userspace unmap can still race with the later copy.

Link: https://patch.msgid.link/20261104071002.49693-1-dennylin0707@gmail.com
Fixes: 665575cff098 ("filemap: move prefaulting out of hot write path")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kiryl Shutsemau <kas@kernel.org>
Link: https://lore.kernel.org/all/at-XtWBQg3jv3H8Z@thinkstation/
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/filemap.c |   10 ++++++++++
 1 file changed, 10 insertions(+)
---
 mm/filemap.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4284,6 +4284,16 @@ retry:
 			break;
 		}
 
+		/*
+		 * Some filesystems can extend i_size even when nothing was copied.
+		 * Prefault writes beyond EOF to catch unreadable source buffers.
+		 */
+		if (unlikely(pos > i_size_read(mapping->host)) &&
+		    fault_in_iov_iter_readable(i, bytes) == bytes) {
+			status = -EFAULT;
+			break;
+		}
+
 		status = a_ops->write_begin(iocb, mapping, pos, bytes,
 						&folio, &fsdata);
 		if (unlikely(status < 0))


