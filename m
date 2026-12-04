Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385457;
	b=SSVKlVjtbDKYDpPPJsQQbtmMeIwKw+JAL8LDFz8trBfp9I4XXep+fsZ2n8gqQWGjIwJ3
	 q4fqd+HbsLfmDAv52w+35DLmLvXhUdbdrPKJipOhorNmgmY6hiAizlNwVYFNTQNry3eUi
	 fO+dS6xh46u2JH+KiIgLHHOwNf2uhkQ1EzaMsa2R/28IlmXDbbuR2HtmeKPMK0OEvild8
	 CuQIgpWLDdsc4pVNy/OniBycK2lmE5d4Bgy3o4UKo6a6rtCDUtH2s9fbNsLBwZSBxSoHG
	 tH7/HLtBdqEmzGGjUGBFk38cIvGAtA+6T5SjeVz8jLP1Z7Fvnvw4uQVN4k2hDSJ8bqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jSSefvddrojpkkHzd89bcoaJHrI0G2+J0YknflsNXlA=;
	b=Ye82YlprkG2glNbRofyMH7Md3u/HNz7EGQKztxZhz10MQ4sgYcVB0TqClL4RwjS1jic8
	 QAh1UWaZJw3VEWDLNYV6jgNnHez5TdYRUrNrOwE+bE3sfb1iKdXnto1OuqYRhkGH2K6qW
	 54cdiGdERv/PZPj4ZHRbJATSy81Pe4SF6wlioxLe4y621kKpkje3qB1ZqkA3RUsafPDKp
	 TBfgbslu9mwRenSMSULQ2a5OjhoJWyei54ZnyThce94/1HySVbqedbMNcQnKogbhA/nCL
	 uASK3RdVZfFJ1wSW8pjUQ0l4ZO9B5TfCLuA+tfJkWG70zXwIWWQw6zfF+VsXXDNLYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WSiD+U1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC52E606A322;
	Fri,  4 Dec 2026 11:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WSiD+U1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD37B1F00931;
	Fri,  4 Dec 2026 11:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385457;
	bh=jSSefvddrojpkkHzd89bcoaJHrI0G2+J0YknflsNXlA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WSiD+U1/1aurx3qaehlIpBRMEb2fkPwjKdz/xyKhUm9EgmrVGCm6r3vWENG7FMnlR
	 6HHR0EpkXISkzXhr7JGZzX2UVmaDBWR4pLR5ieV4LxdpJ0B+SgdAqFNjMQofmVJTP/
	 zW4iaRLfqcBKNwqNeQicdiPAhqxJ0wVy2C/wOAo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	=?UTF-8?q?Jan=20H=C3=B6ppner?= <hoeppner@linux.ibm.com>,
	Stefan Haberland <sth@linux.ibm.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.6 0564/1167] s390/dasd: Dont trust userspace-supplied result field in format check
Date: Fri,  4 Dec 2026 18:59:51 +0900
Message-ID: <20261204100716.739711178@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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


