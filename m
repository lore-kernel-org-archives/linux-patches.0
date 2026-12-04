Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385603;
	b=QD8w+TO/Mqywc0HTo0M32EVwo5inmp4TEerhIZRSP7TFiE6a5CpDfbBzJQaStqU+1vTY
	 LfqIGF9lctVYm57KKGMUi1KLqpVL/lFXkiYodmeTIgJ47s3x0MGQUbXzTHxwEK3Ns5zHQ
	 xZ0Wu++f372ZlRwij1wnZRpWZMiCer5/AMkTqKEJLqjIgeoDnN5da2pVPbGtUdiBNR0ZF
	 I/eRULurYD/+ixFuYGDK0V0tF5kEw2C4z1OsgE8Pl0MCgYuTPzh8qsE1fPWe+otlhoNwM
	 fqpLD6uLMy+MML/P9shnS1j7+KDh3mg+RywWi/dnfgqOcLlq4SRuPqeIjYq8BiZwPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OUKgK8UkmFU0JqNWHmMZEqOhAFedoE+XsndLl1mJaws=;
	b=EOD++AgrzTp0nCqQvEgM8JQtmMO8/j6cdqafWyA63TwBuicTTQkwf+w+7HNpUdmuHSK4
	 c9lohoy3+ZQMZH4bfPUZjiexhezjUsKt2X8LYPmpC29T/RpKPhNuH5ywYHGje4XRyMpdo
	 4yYrNMYS62sQZUy8xg1P38v/BSEW0VfOjZBhvQy+XQ8G4SwC19K8tNWeBMyf+pa9/Ajcp
	 2QSPcVCklQHykfJeHEuPsraCmpYC8cZFOQVscKtsF7nOkYf5CHUImo0drNN9gLCTsSlll
	 11VvnNVpJTz8EpxQI4AynCZmSRgWQmZIbUzuSKkG9+VRRI+BeIgcJKh9yYRNUBxT7jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q6cgWFHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B18F606A32F;
	Fri,  4 Dec 2026 12:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q6cgWFHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842A41F000C2;
	Fri,  4 Dec 2026 12:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385602;
	bh=OUKgK8UkmFU0JqNWHmMZEqOhAFedoE+XsndLl1mJaws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6cgWFHE2SgZRczUuf/Q7fxDLUrIBXSkKt8on4BybrJm8SQxxCYiopIwNSUYcc7+x
	 hUabalWM6qi2l0iQ1ouLxAwgxFOqZRWRd2jMYsdgD3jlZkA2eGG/LvhwxwFXbdJY/L
	 cM22WqyYVN2vjNm6LgjFx/Psn2gOCsKbol+vb7tw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0615/1167] dm-cache: fix NULL pointer dereference on open failure
Date: Fri,  4 Dec 2026 19:00:42 +0900
Message-ID: <20261204100718.091693607@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit d12afc2f9ed6e14019fed9c02a74ad699915dc85 upstream.

When __begin_transaction_flags in metadata_open fails,
dm_cache_metadata_close is called. dm_cache_metadata_close attempts to
execute list_del(&cmd->list);, but the "cmd" object is not on any list
yet, thus it crashes with NULL pointer dereference.

Fix this by initializing cmd->list after cmd is allocated.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 9b1cc9f251af ("dm cache: share cache-metadata object across inactive and active DM tables")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-cache-metadata.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/md/dm-cache-metadata.c
+++ b/drivers/md/dm-cache-metadata.c
@@ -766,6 +766,7 @@ static struct dm_cache_metadata *metadat
 		return ERR_PTR(-ENOMEM);
 	}
 
+	INIT_LIST_HEAD(&cmd->list);
 	cmd->version = metadata_version;
 	refcount_set(&cmd->ref_count, 1);
 	init_rwsem(&cmd->root_lock);


