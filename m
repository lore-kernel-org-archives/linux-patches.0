Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388234;
	b=oSrkwCzo7o+Ju8bpxmdwbkD2qHfOqZ8/4i9nzC2nmAZ7ediyR67eqK5754nJW2H7303O
	 wah8YQh/aslBT/aInKAruUMIptZtvVWeMRpzgKIuUUf3eFdLHu5tV91ddpp0QRe8eKbmk
	 +Vuz5/Pq5t0EohFIN8F1JFRXqzBjLS4LLPM/HZ+z0s/1x2jwMppcxSfYluf8bG34VdeKS
	 cykINatW3jpxYxmceXfaUcybHKcClKa5H0Vh9bZIDnNgmf+ug0Lg3+0hRvkEsGJ37T5nE
	 nQBCKej/1JOwB2vVvVIJmyM4hSAywa593+64Dlfm1EONoPng5/liLABEo01C9WPUdEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Quv/0A09xPAdDXv1obVwSsnRg4Hc0/JdYapdTz1kpdQ=;
	b=mCQRQUqREhontZxigKDW/Vt5+N3bJ/nvBGuDlSF2bkdcz7h2pSgEp1vke42bXDCZGskg
	 JJw3i0DNtA4tAQ86lB0x6JZwwk/6NgTKJ+ZOaF8xury13PHtdxL5R2bPCi/BhGXvXxrew
	 6zLrKXJtKE8bSmHfK4UVnQ6XvapzFej3Oz/Jx1yieh3D8LFdErKmZ90eR0rE+Inj/OmIy
	 68EaLY6fo4HWtgR3s2eTsq+iTor457FlIbDQaNXpAvq2RSbQy77IaYZwySITVYlc/TJG6
	 E08yUpmOOeKtKbhdNwDnoVzDxaxUSkAcWUMH9YsF71hzGxEj+RirApTXFyAgINHCxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xed0iWXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B32D606A322;
	Fri,  4 Dec 2026 12:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xed0iWXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59741F000C2;
	Fri,  4 Dec 2026 12:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388234;
	bh=Quv/0A09xPAdDXv1obVwSsnRg4Hc0/JdYapdTz1kpdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xed0iWXATR1jWXRJKIrUDIhnTCDE5uFksk4QUtCQkjry2crrydwcWjMPm8hVjizM1
	 IBaAZZwbk2OSZEIMSAtFkhvx4dTqlzVKW4q+6fvt/Qw1WnpwA3JQwerF7JqN1XXx3u
	 /rM0A1EEnbzc+FYyKMvJHd86SnRIIBJ9/vA9dOWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	=?UTF-8?q?Jan=20H=C3=B6ppner?= <hoeppner@linux.ibm.com>,
	Stefan Haberland <sth@linux.ibm.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.1 0534/1059] s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
Date: Fri,  4 Dec 2026 19:01:05 +0900
Message-ID: <20261204100658.044190401@linuxfoundation.org>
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

commit df56f7a6c20a5eb2794c0a7391bde50ba7c8c54b upstream.

dasd_eckd_build_check_tcw() allocates its request with
dasd_fmalloc_request(), but its out_err path frees it with
dasd_sfree_request(). The latter uses a different pool and therefor,
leading to invalid pointer arithmetic and a crash.
Use the matching dasd_ffree_request() instead.

The same error path also leaves start_priv->count incremented
without ever decrementing it again.
This leaks a permanent reference on every build failure.
Decrement it before freeing the request.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260722103704.1709668-1-sth@linux.ibm.com
Fixes: 8fd575200db5 ("s390/dasd: Add new ioctl BIODASDCHECKFMT")
Cc: stable@vger.kernel.org #4.7
Reviewed-by: Jan Höppner <hoeppner@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
Fixes: 5e2b17e712cf ("s390/dasd: Add dynamic formatting support for ESE volumes")
Link: https://patch.msgid.link/20261112102608.1057852-4-sth@linux.ibm.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/block/dasd_eckd.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/s390/block/dasd_eckd.c
+++ b/drivers/s390/block/dasd_eckd.c
@@ -2606,7 +2606,8 @@ dasd_eckd_build_check_tcw(struct dasd_de
 	return cqr;
 
 out_err:
-	dasd_sfree_request(cqr, startdev);
+	start_priv->count--;
+	dasd_ffree_request(cqr, startdev);
 
 	return ERR_PTR(rc);
 }


