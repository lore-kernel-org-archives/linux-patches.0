Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388299;
	b=syTH+Nuk4L1GEJbL2kdZ39nZhtUB/uNYC+K5Uk7dY/y0hOdhN9x3jM4QamW+7v0Waozw
	 4XTWv8vUvlJD30kC9Xcw/numZcYSkeU8ZCclpuOH8iobevaMsV30upKcArMtbMvHo1dFy
	 I816aTDEfR5zGqQkZMuG0oCr2e7fmOfytGuM78/t4otS7shtnHrIOACecP8+hNEHspflP
	 9yxv9o6TqKuTiA/x8Is14aB+2S/OJ4ktr48QJp7bfpjmK/j80vYeoLhD9OJt9uRrOWuwK
	 wgRpqEVeyXh4f8KrcmQiFAj2D/JjA5xpesgw2kRfzrXmX2wPprz2lw5trNpwKfe4CnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eihm4+Fe+D+qknNalATnNN3zlUIT4IgnliuxfpfUrWw=;
	b=S9TX3iRt/I+m3TkdIAodQjCTRdapZFymOM9VTAlaV4mgkbOqDZdeGtlcR0FHaZMLLdKp
	 KaccBKIkn6o4v6lWfQInXPu+ur6Rr3nWp9JAcPkAOC4LQRVrDK05DndY4Wp8zkElZLrjp
	 KGiSEj1mfKnp6AQ4eAnoKc/xOWp0kOwf2sK+Yh1+798DTmdCOo8KUvAeM/OLPjm2cNsif
	 1GarjyLFeExQPHjnmkf4W8c+upRbyVoX7xaRN0u1dKtA15cZmg7dpNKLblGxgPsvjLC/f
	 ZTBVruyJsssxb5ILisO3MOoefpCop5+Cef1AifCc2GzeTu8DmV6OWSTZqEKWEFXl5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kdv+h6NH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE879606A337;
	Fri,  4 Dec 2026 12:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kdv+h6NH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0FE1F00897;
	Fri,  4 Dec 2026 12:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388299;
	bh=Eihm4+Fe+D+qknNalATnNN3zlUIT4IgnliuxfpfUrWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kdv+h6NHehgHUjhXKXDKVEEOCTOppX00S/Vlj2VhRdvZVHRKoY2Wtb8i4PHukvqHJ
	 CINdrK53gHEZW1gTTKOELvBzbeO4NdrejmPnzPVpIDzUQIy019FWbPx5lCL2abY93k
	 xJTdc8E1/EZq8ZlYl5cfRVsSX6bgHzRQoNYV1e1o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yingjie Wang <x-professor@outlook.com>,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0562/1059] dm mpath: cap queue_if_no_path_timeout_secs
Date: Fri,  4 Dec 2026 19:01:33 +0900
Message-ID: <20261204100658.728808091@linuxfoundation.org>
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

From: Yingjie Wang <x-professor@outlook.com>

commit ae5b40accbc06f93e6a513e0e9a07fd32b197e49 upstream.

enable_nopath_timeout() arms the no-path timer with
jiffies + queue_if_no_path_timeout_secs * HZ. The module parameter is an
unbounded unsigned long, so the delay can exceed what mod_timer()
handles: a delay above LONG_MAX is treated as already expired, and
values above ULONG_MAX / HZ also wrap in the multiplication. The timer
then clears queue_if_no_path right away, and I/O queued after the last
path fails gets -EIO instead of waiting for the configured time.

On x86-64 with HZ=1000, 9223372036854776 seconds failed a write after
124 ms while one second less remained queued throughout a 4.2-second
observation window. A value of 18446744073709552 seconds wrapped to 384
jiffies and failed the write after 455 ms. On 32-bit kernels with
HZ=1000 the delay passes LONG_MAX above 2147483 seconds, a little under
25 days.

Cap the seconds value at the largest whole-second delay not exceeding
MAX_JIFFY_OFFSET before multiplying by HZ. This prevents signed-delta
overflow and multiplication wrap. The timer wheel's existing handling
of very long delays is unchanged.

Fixes: be240ff5e402 ("dm mpath: Add timeout mechanism for queue_if_no_path")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <x-professor@outlook.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-mpath.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -801,7 +801,8 @@ static void queue_if_no_path_timeout_wor
 static void enable_nopath_timeout(struct multipath *m)
 {
 	unsigned long queue_if_no_path_timeout =
-		READ_ONCE(queue_if_no_path_timeout_secs) * HZ;
+		min_t(unsigned long, READ_ONCE(queue_if_no_path_timeout_secs),
+		      MAX_JIFFY_OFFSET / HZ) * HZ;
 
 	lockdep_assert_held(&m->lock);
 


