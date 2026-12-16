Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439159;
	b=Zz3zDot4LkGynTdzn83gpKZdh41xDzrEtKND6nBQ4yudISsQlGCb4Flw8zQGT4TNeQIl
	 Xmi/wDSv2pbDrytK0JnlOHe5kokGD4Yh2uZXo++wk4nJlONuOsCunE1n/TPRfpHp04U4w
	 BtAZqS/aXx0kjAa3Y7OImO3eQ6WwgBCAuTHNkd5CIcfFcUhH6uL/lcIrTnEayV2A9th1l
	 ybnoZKAMB8/QPolXmpSkzgoRHcBBmj8AadF9WEs3m2jud6n2wSJpDCMQOnEoUUaSAqy1q
	 xnFe+R+p0rtBcTBeGQiRzWucanwWvsq7QFXqEs6oNXbc8AoEQNDw87DQe7M8z0kAWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k/Vh0qKu7jzIsRWdPkzal0TGo56sJ7PcOiZcAElfsgA=;
	b=ItObZ/JxxK8ZQpflO3mjfpgwYL5RnDVmap/CgcoPKT2fIGa1eTI/6lJRAm/mfKJN179M
	 y+5LVd5hG0SKPGvDreZX81EZZHKoav9+zkLL86IO2vVK6edFRGSylSRn8AEOcCQE5niKE
	 1e9OfixWMXFJPYHG8T4ImFu9GGtHqfx0EpAayYjojofr0ongyePw7e1tVGTwIFZZrLHuO
	 C/7XcOe7FSRSFsHHPU7cVTRL1M7+KgMet3e+sJtpZLkwyl3b5CgU9E73QaVTUvA/v53dA
	 Un4LtrHnV+jXSfZv56tn8DfKeVFgYdzbmuUIR4Y2LqCXAfM4Bx0hh3+KGysSdBcjtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qvSNPwoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C858B606A31D;
	Wed, 16 Dec 2026 16:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qvSNPwoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285411F00936;
	Wed, 16 Dec 2026 16:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439159;
	bh=k/Vh0qKu7jzIsRWdPkzal0TGo56sJ7PcOiZcAElfsgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qvSNPwoN0h05vQHdsW3Idw413y1Vh+95+P0X5ZwzIAnsDEPd52zgZd6nySX36Hh/o
	 /pxVR+oTxMnXhl2KqGZlB49YQ0UEfx/YhOT28PNzbetDgsdVAxT/woO6QkOiJxou1a
	 Bf1fBaacKIe9DvaZeVyKSo6IcV5VjF6pNWl7CA4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 561/986] drm/amdkfd: lock event_mutex while counting events for CRIU
Date: Wed, 16 Dec 2026 15:47:00 +0100
Message-ID: <20261216145342.368037018@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -2055,7 +2055,9 @@ static int criu_get_process_object_info(
 	if (ret)
 		return ret;
 
+	mutex_lock(&p->event_mutex);
 	num_events = kfd_get_num_events(p);
+	mutex_unlock(&p->event_mutex);
 
 	svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
 


