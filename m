Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869382;
	b=Y8x2pjJN+IYB5/Tk8TZAQKs9wRyCRFmXZrtDoyMCCjnKrvnPBm2st6mTOns7yukZrYkt
	 0SxevnQS1Q+2/TXUNfCy6U7Xc4WTTcCQfxOlyot/Q4a5haIjpR9LYLdYj7dyMsNs3WgrC
	 xpBL0GoY/uuKNfO/qpa2CTmZZPhFHMYZqqXdwm1ta5KQf+Ul+NGO819ZgfS5VEUZ/2geF
	 b7v1k58KyZZbPBvKVycyRNlOH1cVd4i0QAYUI6rSEWiJTeSjbDzot6qzL+lL+pkFyw3xb
	 Risz3vgDNQM7/S4JAPnX/mcGidY066PZS8PtXURpXTXL4eei0d5AiPKM+efrULbXdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyBSlkUcJ5aKdN4+SOX2qC10pZLc/GSic2fA2WDeODQ=;
	b=djutcEck1Egv4PA8bW/1L9WnQS89kk8J/8C1kyexHOinxMIN2HAw2BVTiKU03dWRqqgk
	 O0cTv3Bb5MfsYov8iQohDeUsxEjNYRsetyvz0IBjCZmHYe6OavESbqM/iZXA3TWllPYrr
	 paZe8TvwnBIQ13VvdRrWPmdCTbk+AcfmGkzjBGnQfmZYk+oVlTdGnEwJuXDS/ay4ZDF64
	 8VE+QQeI2eFuo3UlZ0frL0VpouyAVRhoVLTt3nqxvjtkeJD4+oQxtVTjV09opjyoeFbSE
	 mHn13tZ7VJYaFkRZs2XwS12XOt40X801TcYDwU5U/0mUwuVXGjUr5isLWmAKP3XOSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqp8oNgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFAB606A31A;
	Mon, 21 Dec 2026 16:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqp8oNgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD6B1F000D9;
	Mon, 21 Dec 2026 16:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869382;
	bh=yyBSlkUcJ5aKdN4+SOX2qC10pZLc/GSic2fA2WDeODQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gqp8oNgRx8lB5cSFDQW1xE/GjuJMazTlvY4qDXM8BgXk4CtHL7y66cAinf+FIaR6Y
	 zTpC1hioEYq45mNoymy8wg+sTbmB4r5Mu28yvS6uI6zQFJQD0RBvKONnyhSbib7Sxe
	 vzDs6qi6+DqyZlfCv/aCCN4Ck6/5FW1zZ4as1ufI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH 6.18 015/336] Drivers: hv: util: Fix transport teardown on util_probe() failure
Date: Mon, 21 Dec 2026 16:49:16 +0100
Message-ID: <20261221155103.673444905@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

commit ee553219316d2012856d24e2bcf47c750030b64b upstream.

Commit 07a756a49f4b ("Drivers: hv: util: Avoid accessing a ringbuffer
not initialized yet") moved the creation of the KVP and VSS transports
after vmbus_open(). util_probe() still calls srv->util_deinit() when
vmbus_open() or util_init_transport() fails, and hv_kvp_deinit() and
hv_vss_deinit() destroy hvt unconditionally.

On the first probe, or when hvutil_transport_init() has failed, hvt is
NULL and hvutil_transport_destroy() dereferences it.  After an unbind,
hvt still points to the transport freed by util_remove(), so a failed
re-probe frees it a second time.

Skip the destroy when there is no transport and clear hvt after it.

Fixes: 07a756a49f4b ("Drivers: hv: util: Avoid accessing a ringbuffer not initialized yet")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
[hamza: drop last 2 lines of commit message]
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hv/hv_kvp.c      |    5 ++++-
 drivers/hv/hv_snapshot.c |    5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

--- a/drivers/hv/hv_kvp.c
+++ b/drivers/hv/hv_kvp.c
@@ -827,5 +827,8 @@ void hv_kvp_deinit(void)
 
 	hv_kvp_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }
--- a/drivers/hv/hv_snapshot.c
+++ b/drivers/hv/hv_snapshot.c
@@ -461,5 +461,8 @@ void hv_vss_deinit(void)
 
 	hv_vss_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }


