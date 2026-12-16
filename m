Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435424;
	b=5hpsHH3zkJmuzryD6bcgYVnB0XW96WH0a1b6bgGra+e8ch2O9eHseDhPjC2fr5vyErvK
	 ZM/3ttRrbok7lyeWMnL532wwIbdFwHq9RwNXJaWNoAf+veX/uUXW7lZIeKx682XXm9XjZ
	 mrdMBzo5E/1buBpFRR9TZwNEuf+1fQYkWhdBNBpA3w4lH7U7mDdVPeVFrz5eL6XfsxwzR
	 fARJbQVFIbcRgguT+SyA8ehy3XA6uaQTnTqBfG2sE9b2R6cMiQgATbsARhjPOpO0E/c+s
	 dWyajDLJs6cwJGPC2aMgYUpWWKeKmSP21fk6/ZmWQ+ciDTDw8f5g5tylKrRi/FG+8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0f4HX5KmOVGX2h7u5k0s5qeN5wt2kK6cdBAwOR+7Y7w=;
	b=DTHk9EUv+1VOJuCjbJRsJXuzI+TTxi+c8W6WjVe3AZeohBfXl9tAalNqf1gRFxCLD53Z
	 7dofbByVmIXclHz4BbjXHDuMoTPugEJmwhC5Pf2iQOBXKARPP5za1RdSqLyPZy5cL+TNN
	 gZFjH26dhewTBM8qqmda7+yBYvmeUzUTczTwbeKW1JwYaVOzbJ6vXT3zQTPfofzrKYtBZ
	 riY5jSz3JJH/ZFGnlz+7TMX5oilXcxEQu1o/v4AKDqHR64yCf48Wd4lKgzSwwMe9fhmOy
	 IyUpjp7bylOyKDV7W0veSAwRkinyQUsa28CFNxBHjqCN3FtvglCcWQOzt6D43L2Uybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=erwhTAgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230C7606A324;
	Wed, 16 Dec 2026 15:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=erwhTAgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC781F00936;
	Wed, 16 Dec 2026 15:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435423;
	bh=0f4HX5KmOVGX2h7u5k0s5qeN5wt2kK6cdBAwOR+7Y7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=erwhTAgw0cKsD6N8qMFlJox98B2wRUCczddgTfMP6QOn5NyM6I2lfiauV1gWVKgP9
	 5LQsaBqAThNb4BdqKufNZGeBol35UP0Q5Xpq7PzEO7GBZS6q4+uDH/Dmf9LGmRK87f
	 JZ6pdqjuU2GqOzCuT2o6hY3qqIwZ4/aUZTZCIaK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0658/1124] drm/amdkfd: lock event_mutex while counting events for CRIU
Date: Wed, 16 Dec 2026 15:46:39 +0100
Message-ID: <20261216145359.154261549@linuxfoundation.org>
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
@@ -2236,7 +2236,9 @@ static int criu_get_process_object_info(
 	if (ret)
 		return ret;
 
+	mutex_lock(&p->event_mutex);
 	num_events = kfd_get_num_events(p);
+	mutex_unlock(&p->event_mutex);
 
 	svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
 


