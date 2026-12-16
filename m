Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445230;
	b=bzEbvj/rzfNenlsIIOcSg4es5JIybsIi1T512TWiTbx2kO9RxwjfmsC36EFKPi+yWwRK
	 EW52etc1IAMuhC0s1zmMR/mWJGupIDnc4eOKhhV/fPQZgZ84X38cRDbmt6V4LPdgmxFE8
	 pMYfGQMqekJXlzSQ67vYT2ieSEdAj2pvRDSYwuf1iDGZFHxh/lkbzDAIstYsWOo7rXmxE
	 iR6LRldbiTE1uoL2wbCYgNPp1cBKGxfnYPe75z1Eu6F3HPlfD6mPjx3WV/eRQr9lldRMt
	 CRgULOVD8Hkrs1kTkKCD5m6suKGmaT0IieUUnnOXiQRkaNHNcn81kAxciiStb4v5obQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stfwJi1KVbcTgsjMnOZrtxRiXVLeb2Zu3y0dKjy3Zgg=;
	b=AUOikb32lyX/0pPmuUu9eMdB9B6qun27cPA/7K+PfERz8+j08O8XLLijWwKFkP3TXDho
	 0lCC8+V7nd279w4QcH72E7B1nr7WyeV0ZoiJiYCr4bQK0mxdnJ5KzlqZ8h0ge26wtWK7P
	 OkJlwkD5ferB03fC4cD62Y7Oh9/SEl80X5y1zijWLvh3wbxfaAtpCRAMJLZibyMtV5QVX
	 RwVcr28M1N1V+Tm3wZRrnhtyztLzCm3VCYBd4S4I5RXi/UvJ3ZJ0R01hQqxPJXEldSKii
	 05dIId0cVrMPRDZCpYCUv3DJeMKv2adad6BEhsWVtW24C4lOUS3jEimH31Ghcc1YE/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lu0zdqLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E5E606A31D;
	Wed, 16 Dec 2026 18:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lu0zdqLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069411F00936;
	Wed, 16 Dec 2026 18:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445230;
	bh=stfwJi1KVbcTgsjMnOZrtxRiXVLeb2Zu3y0dKjy3Zgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lu0zdqLr7D2dloFCR74woQfIDGAfyuTv3ta0URZL/0cvfF4C1G1nnfzFVetRVx9cf
	 r/kE7j0n/OgYcdpIEz4qv0anbNGDAHXm6hL4WC6mOnxE7laABBqSrOsYKsttMSIMEt
	 z2J/+xkgUpzDSArj0hJhq3gtAVhjDtvVdffvNVyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 386/540] drm/amdkfd: lock event_mutex while counting events for CRIU
Date: Wed, 16 Dec 2026 15:50:43 +0100
Message-ID: <20261216145256.967480859@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1963,7 +1963,9 @@ static int criu_get_process_object_info(
 	if (ret)
 		return ret;
 
+	mutex_lock(&p->event_mutex);
 	num_events = kfd_get_num_events(p);
+	mutex_unlock(&p->event_mutex);
 
 	ret = svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
 	if (ret)


