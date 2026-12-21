Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870007;
	b=GmHGIIsCDuwfE5gew0GankndpB/s4r0szbl/fb1E0jQeawxrFuBgrnKPHUE3i5WnaE0N
	 8LmJNN/k2m2+fUhUnSVHmDcn7R+y+CU3TPdsNwdivZ+KHUbTZh1rfJ9gZj7Tf0eBJI0Aw
	 s1qArOqD+2GAT0/zEGN2/JdNEGW1BnpqERod4YrdaG/gKfUVIffKo/DEJirdk+GFC+fhc
	 ZDzRXyUQ69X4XsAcAxMKFQtHdkliXBsQG+Ia5GwPvJb7TGFQTZg21Drp7Hocb5XEME7zq
	 /tbVxGYDH5HbFmUch1mHRzXfyXPmrtufBiKpHQAC0Z2IY4y3jsIzYfjF0msjmVRm0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VA9AZW7bg3R6gRKfBalKS6g2muVF6pmD2JZyc45TIQ8=;
	b=qHpMGQeJVNUfUaOsN9jdvRYQwRGzmPT/j/CkXSqGmeTCElF71F395XL+dSkdnIDkw/Zu
	 axdW/T8hJaBKgbGSGjo8odHClBObmGl4hb5B3FuUWupHXri/Q/0ybDZVrG2y49QbJ0X1n
	 MZazt3NrbzrMwaEfmYcKNntEuZyNW1rdUjASmZIfqvyIIB6QhjAzKvOiWn/H09klrIrc2
	 CEK888Vhw8GSzPURxC34UXP03sslwrcSbJFEzxH/Ii3hRnesUkYLHJ8769Ijmjb6x2RH1
	 rATUxIMbyRTnJfupjPaUYPqSFx8enhdQmmEpxAfCaRifvvDPzWcQonfHleA9PopT9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FXOTtbVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86077606A31A;
	Mon, 21 Dec 2026 16:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FXOTtbVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77A01F000DA;
	Mon, 21 Dec 2026 16:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870007;
	bh=VA9AZW7bg3R6gRKfBalKS6g2muVF6pmD2JZyc45TIQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FXOTtbVAV2ylNm+ZMRtF04w9SZHLJTeO5K+9BAb5fxPk5v1RH5ncAx5IW+FNqCYUX
	 KgHj+p/akkYV+oMKxZiZKsD8Lmls4E+sZPpG6b2Aza/TO1Gnb/fN/eErFIYGDDUJZl
	 xRKWGqhD6JuYLTEhZyCajSiqzhWNce6swFzRCIso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 262/336] tsacct: dont read the leader of a reaped thread
Date: Mon, 21 Dec 2026 16:53:23 +0100
Message-ID: <20261221155109.464699373@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit e433a92d8656b827793a5c8ae06d9115e118abda ]

taskstats causes a use-after-free if a process exits while the stats of
one of its threads are being read.

bacct_add_tsk() reads the start time of the thread's group leader. But
taskstats only holds a reference on the thread itself, so the leader can
be reaped and freed in the meantime.

The fix used here is to read the leader under RCU, and only if the
thread hasn't been reaped. A race with exec can still give the wrong
time, as before, but it can't read freed memory.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
Link: https://patch.msgid.link/20261208195337.14861-4-mason@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index ed5accc15734f..932a1d9b5672e 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;
-- 
2.53.0



