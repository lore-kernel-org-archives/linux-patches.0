Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436373;
	b=QSwkvB0DgzZBwnKjfP4nzfi3pNBD3LmX3zpYQX/OQbq0m1fWJsfd4gW1fUgCxLUyNfUG
	 9YY4y0vcfxaypWXapYS1UVUrT29OBCmygTKLeazmAomoTO9K3DSHvwOIotmrOf7yzsYB2
	 wGN3uLw38CE/6loshf0Sv8sirJsQ20xn4DnJoQWWVcinu1UsVcEVbt9YsQxGPS6c9toY1
	 Qb6SD6DjIpLIVJID/Fo2ZJYnC7EASlvv8aWmvd5T0b61FJS1wNCt0DBLxOTy4OepWg7m6
	 9MdK8xasTRiMlSytJiYUSNRuxCGiTh70w3D98y9AKbm28wmZQyDb8tr5ffLkRJ7Me4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+JLB6eKE4N7nm4CunR6KPABuuw/pYXwy9Mw+uGCego=;
	b=dL8hTjgnYyV8gOkB9WR4z4ANQIPHfbv4zcV8IaPZdoIc4gf5NhagFATo968RakHboFx8
	 K0CnrpFofqeXnHQsK/56HiBcio6KbkW8RPHWrqpRoyCEXzwuxcX5oCtHmVXfnwMSb5K8a
	 7MT0R7MHa/Q4Y/t2AvwIVxs72dWestUKPHSnjA+tpmyasD0PeU23T4ANpBcT/E/NxpUdM
	 BX9fWZea6leHBwCC8ZfP1+TGWkIVT9ZRK8VFOyqG7wv/UJlNQOxrPB5O07XCmiaj77MVV
	 CSSoe8O6cfxeDt4WZRQ3maTraSjt57mMF57t7NmTQRi5wsAtH5GvzE2NLC3yyDnkk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SaWRYFFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BD0606A320;
	Wed, 16 Dec 2026 15:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SaWRYFFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3171A1F01562;
	Wed, 16 Dec 2026 15:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436373;
	bh=y+JLB6eKE4N7nm4CunR6KPABuuw/pYXwy9Mw+uGCego=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SaWRYFFzVvwmBPJyVzZR8OdMeTKdcuPOTtDwI6phTVJTKmNi9kc2kkvsjm4C9pLvW
	 JVS86k5zJxDCS7Ftc5t7El5V1m+mBI+idcP1tfhpk/VOt/sJmyFGKkUDY+woao2g6T
	 P2k5zgFmKRjt+yVIGySs7QYzCsBwHjAPqElKgVsY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bundschuh <mkbund@amazon.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1034/1124] smb: client: handle zero DataOffset in CIFSSMBRead()
Date: Wed, 16 Dec 2026 15:52:55 +0100
Message-ID: <20261216145408.662788110@linuxfoundation.org>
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

From: Mark Bundschuh <mkbund@amazon.com>

commit 5449fa133d3aa0e0fe497b1fe793496b5c8f499f upstream.

commit 5be5bdda5863 ("smb: client: reject out-of-bounds DataOffset in
CIFSSMBRead()") rejects any reply whose DataOffset points inside the
READ_ANDX header, including a DataOffset of 0. Windows sends a DataOffset
of 0 for a read at or beyond EOF, which cifs_readv_receive() and
SMB2_read() both accept by treating the data as starting right after the
header.

Handle it the same way in CIFSSMBRead() rather than rejecting it, and
keep the check that DataOffset + DataLength lies within the received
response.

Fixes: 5be5bdda5863 ("smb: client: reject out-of-bounds DataOffset in CIFSSMBRead()")
Cc: stable@vger.kernel.org # 6.19.x
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifssmb.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1737,6 +1737,9 @@ CIFSSMBRead(const unsigned int xid, stru
 		data_length += le16_to_cpu(pSMBr->DataLength);
 		*nbytes = data_length;
 
+		if (data_offset < sizeof(*pSMBr))
+			data_offset = sizeof(*pSMBr);
+
 		/*check that DataLength would not go beyond end of SMB */
 		if ((data_length > CIFSMaxBufSize)
 				|| (data_length > count)) {
@@ -1745,8 +1748,7 @@ CIFSSMBRead(const unsigned int xid, stru
 			rc = smb_EIO2(smb_eio_trace_read_overlarge,
 				      data_length, count);
 			*nbytes = 0;
-		} else if (data_offset < sizeof(*pSMBr) ||
-			   (size_t)data_offset + data_length > rsp_iov.iov_len) {
+		} else if ((size_t)data_offset + data_length > rsp_iov.iov_len) {
 			/* check that the data lies within the received response */
 			cifs_dbg(FYI, "%s: bad data offset %u length %u for response of %zu\n",
 				 __func__, data_offset, data_length, rsp_iov.iov_len);


