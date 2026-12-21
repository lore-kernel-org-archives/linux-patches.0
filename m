Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869817;
	b=xotl3RSHBrTvGT+e1MFfs9OGjWdUiZrxcSiQio2p0UkAH3qYWB11FpehbOxRANDJkyfZ
	 OqCnpTpSDSesPK+5CJcH2Hh9ApEJqGb1EBMghkGPVbkZ2DRbI7PDHmZtVZROBEpHtqIv+
	 XpiuO5tDtELA5cwfWN5/yEn3UdybOlKIVptb0LxLrwty7en0udZ0b+SrV7UiqLZ8QV2qW
	 Myg71Dr4eitNaPPMqtsrHLikjXs/SKTbFmYl+dJcQqt9yfLAoSfv+z3Hc9T9T4qdJk6vY
	 XZhRaJs6mZMYtLvG0r314GPeq6t1SzYcP85iOJ1KvRv686Cdfnf97PE1Pz4MItzX17Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vNBxAH7fyRAkM/mbIn8hfkL/vPRFHRsg0yfJ10tEGd4=;
	b=VY12tsvpwOovfku1ig+SsEesiOYK+Mxu17HN0igW2JdKgyDDW5slLB0/1PtAcauI2AOF
	 FFQGv1gqYY1tmkit4iD6YHeh23VxcLTjtG71bMjo0YzVxxHwb3aSar1e9PJkG3arhLxeg
	 dxJlG8DpZxQN9stZZHwEGoCdoYM6xT1EU93DuQEe/c8efmtNgJAcwcNbJrlZZJ5ECyCge
	 sfaGlkb61lQo1Klq+D/nUAHoUoMUYXFquhib6gBCFBwU/TRbxnF6b8En580aWQE7dWWJw
	 Sv4ld8rnpKJAczaaU+sWRg4siEXm8FaC9OfCk5/plHdWl6oGtwBQeeu5Jp50tGkniAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b6B1JMEa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB25606A333;
	Mon, 21 Dec 2026 16:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b6B1JMEa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6C71F000D9;
	Mon, 21 Dec 2026 16:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869817;
	bh=vNBxAH7fyRAkM/mbIn8hfkL/vPRFHRsg0yfJ10tEGd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b6B1JMEa78dLa3qAopdDJjltFzXD8g4rBCkUkBIq4tfExxAggiZw0m7RqMkCONdpr
	 v4OzazD7I2exlI/xjPgaXd4le8KaESAWWhb0wmKYGXZGJVpnFj25XCn+4ox3PFkxwn
	 UPSrFGuz+bidDgu+GU8SxWAuHX6h03CF15uGtJe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yinjie Yao <yinjie.yao@amd.com>,
	Ruijing Dong <ruijing.dong@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 189/336] drm/amdgpu: clear ring backup pointer on init failure
Date: Mon, 21 Dec 2026 16:52:10 +0100
Message-ID: <20261221155107.727487398@linuxfoundation.org>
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

From: Yinjie Yao <yinjie.yao@amd.com>

commit ae2f68e630bd66053222e7b3400ceed79586b381 upstream.

amdgpu_ring_init() frees ring->ring_backup on error but leaves
the pointer set. Clear it so a subsequent amdgpu_ring_fini()
call during error cleanup cannot free the same allocation again.

Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence")
Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1fe77ae4352dad3841cca7eba06b14d7e08d4147)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -372,6 +372,7 @@ int amdgpu_ring_init(struct amdgpu_devic
 		if (r) {
 			dev_err(adev->dev, "(%d) ring create failed\n", r);
 			kvfree(ring->ring_backup);
+			ring->ring_backup = NULL;
 			return r;
 		}
 		amdgpu_ring_clear_ring(ring);


