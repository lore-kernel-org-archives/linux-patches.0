Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443582;
	b=jRv1iX2GbEmhEtzlrhfP5cyzGh2ryzzlMxEsKPwGRaQRBnBI76qSn2Bcy7R0vizLtmjN
	 8rjr3+/rvw1Dmw/mUrAi0RkLGhMP7/pQoRrwPBF3BKhyAvoiAvCgpqsyKoRy2LjQuuu6j
	 g6K5unZbfjF7tTLaIAJzk1bBOar4VLe/QxIMkQkf0tug3jiR1ihH1CA8P8eQIMMImvJVb
	 ltmDFYyM9YvNwa60lN/F/fESG8Y7AUStJ3isvcdmIQSLQZAGojgd5XslHf4nbnkcjfxI4
	 C3EPExgSvMF7WYNhAwW3navNtFf/Dj48l4wmFl7DuUptbnEfBP6F9GksBnnuEm2PXTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pDxKcYaYJ+EXRvu8Uslxbm14wu7veOs7AVV/9lxPWTw=;
	b=uDH1RZrywicY3Q/q1ZdY22eeeGcuIAm/IcIGMTQjwVG4D92BU4xMCD3ZvpINsUCIn/fs
	 TjEY6QzJwxVC5MAYHvfgnLm7zMaL25T6bRv8fBKUlKwpWnWQuWjmAN/4YIXenVeqYbbI3
	 hTm0xtZw6gKYrfE1nryRPhDfVjqpI8rbz6T1Loi7Dzrvt3vbMvLnFc/ApURWsRHLntgxf
	 sXxHKl3JCCmCW6I5jByUKE0CdkQvqx0zLN4kqE5yUAuiQ+pfx+j7RBT5yl8dey7koiftm
	 D/wlrvQOZjMFeU/wiCGi0GMvZ5Ioj6ypL0WQGGHfpyxsCISHbrRqljtJrWY9p0FLg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqJaaiDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA94606A320;
	Wed, 16 Dec 2026 17:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqJaaiDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC6B1F01562;
	Wed, 16 Dec 2026 17:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443582;
	bh=pDxKcYaYJ+EXRvu8Uslxbm14wu7veOs7AVV/9lxPWTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iqJaaiDHaqJtpB84wse1Q6zCju8Gc+u/vd5w4sqH+wvh8cZDjX8N7J8/ljLew7L/8
	 j7+HuuuBAlO8GLc+aoB/dZbla8PvT9EnPZRVa661lC22owcCdmf52WHgZqhdjj1jIx
	 +kaGmX27JKEcpeMmg/77A4g3p27hrY+6uLXDBiJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 436/631] drm/amdkfd: lock event_mutex while counting events for CRIU
Date: Wed, 16 Dec 2026 15:50:12 +0100
Message-ID: <20261216145305.583592844@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Changyul Lee <lcy8047@gmail.com>

commit e9f81dc09014e736bbd86ea3f197006eb9a76e5a upstream.

criu_get_process_object_info() holds p->mutex while counting events
in p->event_idr. Event creation and destruction use p->event_mutex,
so the event IDR can change during the walk. If an event is removed,
the walk can access a freed IDR node.

Hold p->event_mutex while counting events.
kfd_criu_checkpoint_events() uses the same lock when walking the
event IDR. Event creation and destruction do not acquire p->mutex,
so taking p->event_mutex while holding p->mutex preserves the lock
order.

Fixes: 40e8a766a761 ("drm/amdkfd: CRIU checkpoint and restore events")
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 536ea8eacb157e1b8d37b09f80e3ea5ac7a711b7)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -2053,7 +2053,9 @@ static int criu_get_process_object_info(
 	if (ret)
 		return ret;
 
+	mutex_lock(&p->event_mutex);
 	num_events = kfd_get_num_events(p);
+	mutex_unlock(&p->event_mutex);
 
 	ret = svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
 	if (ret)


