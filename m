Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388237;
	b=3Q8e2gzR7T9Y9e5ERYd3e+zKfVDoCSQ3dViDtIDTL+KTeu7zRyHziqtHRxInul+n51xx
	 7qPikN49UvuHSH+bf/xyw6EUjqNvFI2jYjyp5xrWuxAw7MVJDUkMocT7/OBO6pTA5NvHh
	 2N4FXtsqWuPi41LoV6LoeCAYqTId7uapnIqWGu8AWg97miOEutnx4FuYTK07JTEVRsmGT
	 UCLXwLt6YHTms992b8F3G8+U1/Ahd+wecDnRqjXRtWyQaHPOY3AkVZ01P/CmVHm04vjya
	 lSg3YT7cK77PfXw92HINMLgvBSdL04JYGiwE7f3xaNgElL60EG4Xz+AA/vdfC5f5b3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1w9KhQewB/lNt5w9ioTPfwRvA54sUbOJvR2dn3lbkO4=;
	b=y91LYPlDmkCi3kiHaTRolC+CdnTc0mF+mw6/Y4JuAgGlonFUGVe1XH2pQ8EWZ69dHN96
	 Lr97dJ4ummF5J+HsamprDqxU+MilGnapIshHMh94ScQ7MQt4+L9xU4Rjvi4NRIAcl15jV
	 XaEaQ26f4uMINeHwiSsd+8oxJAGQXb0YW4kJCH3fq2zCHXkjsfgagY4ZNMs8YGhlaLNc0
	 x28B8w9iofhOE6935AIinWNuwVRvtODezl5OXBp0QPUvls1SjpRn2Y13g++OMgKCuLmNL
	 vP70zTm9yl+oj9KNkpt6Qp9PzigK/GasjosimwJnIlZF9i1pu42o/SozYGX0E4BG2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u/zJwUyj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042DF606A32C;
	Fri,  4 Dec 2026 12:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u/zJwUyj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3EB1F000CE;
	Fri,  4 Dec 2026 12:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388236;
	bh=1w9KhQewB/lNt5w9ioTPfwRvA54sUbOJvR2dn3lbkO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u/zJwUyjbrvxqd7CRyNJnfYxR9S8B1uzorQfVswsLgQinapD91g+30you8cFUryVW
	 AU0CrYGEIFmwFqWvLYvJIX9AtY89Scy7iY4XHgxmWUNBqAMA0iY+Rlg3Udd1HExpqQ
	 U0CUlnmQYC0rkYICjAck/iEoyHQY5XleYPOipMP4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	=?UTF-8?q?Jan=20H=C3=B6ppner?= <hoeppner@linux.ibm.com>,
	Stefan Haberland <sth@linux.ibm.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.1 0535/1059] s390/dasd: Dont trust userspace-supplied result field in format check
Date: Fri,  4 Dec 2026 19:01:06 +0900
Message-ID: <20261204100658.068087459@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stefan Haberland <sth@linux.ibm.com>

commit 7cc2dda4f7aaf596c1796184649007151ff98f8d upstream.

BIODASDCHECKFMT used to copy the entire format_check_t struct from
userspace, including the result/unit/rec/num_records/blksize/
key_length fields that are output fields only.
dasd_eckd_format_evaluate_tracks() relies on cdata->result being zero
to decide whether to apply an index correction (i--/pos--) after a
successful check. A caller that pre-sets result to a non-zero value
can suppress that correction, leaving pos advanced past the last valid
entry; the (partially out-of-bounds) fmt_buffer[pos] fields are then
copied back to userspace, leaking heap contents.

Only expect is an Input field; copy just that member in and zero
the rest of cdata.

Fixes: 8fd575200db5 ("s390/dasd: Add new ioctl BIODASDCHECKFMT")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260722103704.1709668-1-sth@linux.ibm.com
Cc: stable@vger.kernel.org #4.7
Reviewed-by: Jan Höppner <hoeppner@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
Link: https://patch.msgid.link/20261112102608.1057852-5-sth@linux.ibm.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/block/dasd_ioctl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/s390/block/dasd_ioctl.c
+++ b/drivers/s390/block/dasd_ioctl.c
@@ -309,7 +309,9 @@ static int dasd_ioctl_check_format(struc
 		goto out_err;
 	}
 
-	if (copy_from_user(&cdata, argp, sizeof(cdata))) {
+	/* copy only input fields, clear the rest */
+	memset(&cdata, 0, sizeof(cdata));
+	if (copy_from_user(&cdata.expect, argp, sizeof(cdata.expect))) {
 		rc = -EFAULT;
 		goto out_err;
 	}


