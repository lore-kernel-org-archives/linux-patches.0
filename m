Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441660;
	b=BcRbsyhWKiSu7af1zfLvWy2mVWNDyZRjQ6DWgJp2GURyo10key9QeNlHnd0WTAY+Du0Q
	 Y4cfeFYa00L4+Ph0lMA8oSWi9G++GiIxYaUouVUSEaKpeR9CUyxhsx1NEYjpxDI3ixB6k
	 djfaX4uyA4428vmvUA44sIrfM9yZFnmPgAZ7pmjKL+xq2EOCIiqtMWC4OK9ppsnf1YldW
	 t8oSG2MzhnbGh+KeH5h0EVE/7Efb0uz0bLdu0qmY2qrEgPqoxAebeVI1xfSkqqzdSWJEJ
	 oWWDe5NyqxC5/1UTskl5b4WXDsRbzTkNWdIyI2I1uVaPKVeaxdx5hhGu+V9AKP+rv8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IOIVUT4bvSesT+yfzp9hF9+L8lX4pQmTlqsvHA3CCo=;
	b=YnAO15jXxPRbH9Ut5Jq/IVootsQdmMdzm+TKEvCCXOxvnp2XNuD/aHtT3vS6FjHT2ZTr
	 QC9zTUlTp4mK1AWS/ej6ThzPPHUrLgNedotxvhb9sYqkyDl19Mc/EOnBYF9vhnTIBnQqD
	 rhsUDFNzOLY/V61KxQE8x9q29Pk3W1fz/FiRYr9rvYXESy71h2NToSqHNGT3413LH3vit
	 1YYF2LFR2rUQttV93E+W4i2ansasDyMxWsvjNsG0le9s+kAgmJ5XigPbHNPtp2/A254u5
	 r9WjGUGDKOYGjEMNf3q8j+XgDd7ceUuxssqL/6ATyQ96OXkIuS7zoErDfXU+/cA4s0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HG00LHbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258C3606A31D;
	Wed, 16 Dec 2026 17:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HG00LHbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76D8E1F00936;
	Wed, 16 Dec 2026 17:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441660;
	bh=9IOIVUT4bvSesT+yfzp9hF9+L8lX4pQmTlqsvHA3CCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HG00LHbgqw39b+xLxST7mFvhUuALPMVhY//pmj66cbf2wpUPk2JqRAlWReLGaEAXe
	 p5EpvDAGIaV+2AjZzkXub/AVl7EB9HXcpX7ucr2SrDGb+FkSuUEDRPurpZz20TYwhV
	 X3rP3MeFHgAotI0VSY0meR4rdFTII8cTqpnBogkk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 502/747] drm/amdkfd: lock event_mutex while counting events for CRIU
Date: Wed, 16 Dec 2026 15:49:32 +0100
Message-ID: <20261216145319.480229446@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2052,7 +2052,9 @@ static int criu_get_process_object_info(
 	if (ret)
 		return ret;
 
+	mutex_lock(&p->event_mutex);
 	num_events = kfd_get_num_events(p);
+	mutex_unlock(&p->event_mutex);
 
 	ret = svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
 	if (ret)


