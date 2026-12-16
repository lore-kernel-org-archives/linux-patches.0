Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434952;
	b=DFjy/FhcdOVH3PrNHj5AT67AlMAuzpGqCwJyiWhCrd09nypSXXaEe7gEh6XYm0gQ3sFn
	 P37tC8NZfe0UbuL9nb7WrF6HyUhC+Pk29NDu0S83IFUcmF+xfbxU1vvXD6i8gKGa25c3l
	 T+NOCtw0F51gitgfE9GT6n/0sm5Uj6G/6gH+H/nW9/CIG0tsqlEWitKF1Za71p7QHLFpy
	 PkRv2rB9kCQbA5OCG4Sb16nnuWUjTvMoIhqYwELPQtR3aeJ6WxQEPoK/Z7q5J4tIaqMfQ
	 kpBM4k+PAoBRlnwPTC5YJRFlRiDKXQzz349dA+9PtVcRJO1Lv7+iZlnelO/ETyD8nSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c5ydl9F3EzB+9Lx2xAXpd+wZEBNhoI0KDz2aRhDnJYQ=;
	b=Wi7Kpbzv6GO1+vEmlwGbNhPa3BCYYw/x46uU0XHt7kvp5xmlk4POrTvlUDvfB9M3UpXL
	 Qa9PqCPVbhbuMulWf1lqp0QW6REOOEBTAB6R7+oH35IOagCvfAL526j0q9qRn78zvxRfI
	 G+ov2U5MDR9vJkgQHmVuh2F7+fuLAxdramk9zzfIKz5iN265T3KJlSBL3Af1bN/9Fd3YB
	 6s0n0Ld/NNotUw/A1jK/sY+L+TqY85khCOaDViQ31d7A6H0Ef5/Zu9VhPsXZPNLKwtRt9
	 GvZZN6ViqUnqPK8l5wjo1lUxxQcWPHODOiTpr/4ZaKqppOEvdDLFsrsYWUsnY7NQx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FYhn7AFu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E9E606A31D;
	Wed, 16 Dec 2026 15:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FYhn7AFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395EC1F00936;
	Wed, 16 Dec 2026 15:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434952;
	bh=c5ydl9F3EzB+9Lx2xAXpd+wZEBNhoI0KDz2aRhDnJYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYhn7AFuvQlResJpSz1MUbuYQjw0EZwwKm73a45xrjjMu/dZ7PuWv0PDW48N0wmlh
	 qY4CAzRDtnojmGk3Ha/mhtxFaAjEoIxdi9Pche0io1XkfV+pKw/XvDxG8AnbR+GEvH
	 Pa/VwXILRwVrVgKB5KjMofkiKb1kKhfsoVxvmbn4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 0526/1124] ring-buffer: Add missing cnt increment for remote ring buffers
Date: Wed, 16 Dec 2026 15:44:27 +0100
Message-ID: <20261216145355.658913595@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 76a0a6d58318fff8b14530ed9b99c7065995db29 upstream.

The ring_buffer_per_cpu::cnt member tracks modifications to the ring
buffer links. It was introduced for rb_check_pages() to avoid locking
the ring buffer for the entire duration of the check. The reader page
swap function for remote ring buffers does not update it. If a
concurrent rb_check_pages() recorded a page as head before dropping the
reader lock, it misses the list update and loops indefinitely. Add the
missing increment.

Cc: stable@vger.kernel.org
Fixes: fbd1743ecba1 ("ring-buffer: Add non-consuming read for ring-buffer remotes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://patch.msgid.link/20261117151520.3972146-1-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
[ rebased to v7.4-rc4 as there were conflicts ]
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c |    1 +
 1 file changed, 1 insertion(+)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6031,6 +6031,7 @@ __rb_get_reader_page(struct ring_buffer_
 
 	cpu_buffer->cnt++;
 	local_inc(&cpu_buffer->pages_read);
+	cpu_buffer->cnt++;
 
 	/* Finally update the reader page to the new head */
 	cpu_buffer->reader_page = reader;


