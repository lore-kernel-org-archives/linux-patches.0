Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385605;
	b=VCmvXPZ/GAK8lx+15ZCwgr8CFLFjts69A9eVan+9aE9HEKBP6UzyLCAIyFnREOkdv7Ry
	 OWVqA2ZCcvS7PnaJwKV6yZBeV20lpMA+E35PlwcZGyJ2ONSMqv/BuIF+B5eSRuEVFm+VE
	 An3PaLswcG6zQ7DH8e4YFhceX/LLI12Lcc630FIYWRAPFhtWnRb7nzgaPNhuav5ocQ0Sa
	 c6T8C5gpbQjImsNxjG2/Q0JhFM//E/sxzTglllwi9xu2BPdmx4lFPUgF7UmG+CRp6G58C
	 BpOQf31JOLsF/SWlOOiva+2dlebPw8ICOZEkYz4dyHTyTbuHEPUFnEm9JUEkgP3Kz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WjUe1x6mjch/vBBUEtxT397WhFzYcwkVR0dQsQAWjKQ=;
	b=AQMeQfGqJUV1sNp/yS+2dNEnSEdKmBC+UefziRlq42yRNBZ36Jh781I7ma/EjvdawaA/
	 QvtHnlbtQIeifCfc3aXsdS+P5hv/6oHQa6WO58FLMfMEWc0MOvdj7VRyBSFU8D0JPOu9F
	 IzjezJ3q5XA62y8qrAi17Iub7rHwEIC2IvSvvNouC7W8HrsKTDGSm9PRskAEendy9y/Wt
	 kmynqrGL6i3b/ABOrYjiMBhCqrjGmBc5kf8sgF5hhEbIwooUsvOvk0xOyhUxsY0iHFUwo
	 Z5oS1MC1kzsjsfUHHqK9EW+rWCdvdhJUKZQ3gvWlZ5GQBMgIXJdmWqeBXI/JuUvZXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="J5m/ABTV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F118606A33B;
	Fri,  4 Dec 2026 12:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J5m/ABTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8971F00897;
	Fri,  4 Dec 2026 12:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385605;
	bh=WjUe1x6mjch/vBBUEtxT397WhFzYcwkVR0dQsQAWjKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J5m/ABTVhCs/Bu3UhjeeeTQiDLPILsP3JTWOMLIbGrbl21dA47zY+72QwwtaMF/fK
	 hYmezmpk3WbqlJeHwmBvGbLrbnHVIuqXXHJCuMT7u/l+wtFXHPOr0FLoWHEJiJM7Nu
	 jNDnJQZtQj1wnGq42pDJa3wIDYE6kHvgNRk8oZ9A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0616/1167] dm-cache: fix ending a cursor that never began
Date: Fri,  4 Dec 2026 19:00:43 +0900
Message-ID: <20261204100718.115544521@linuxfoundation.org>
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

commit 421420758be348cb90715bfaa26e1211a12ff1d0 upstream.

If dm_bitset_cursor_begin fails, dm_array_cursor_end(&cmd->hint_cursor)
is called. However, cmd->hint_cursor was only initialized if the variable
hints_valid is true. Thus, we must also destroy hint_cursor only if
hints_valid is true.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 629d0a8a1a10 ("dm cache metadata: add "metadata2" feature")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-cache-metadata.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/md/dm-cache-metadata.c
+++ b/drivers/md/dm-cache-metadata.c
@@ -1451,7 +1451,8 @@ static int __load_mappings(struct dm_cac
 					   from_cblock(cmd->cache_blocks),
 					   &cmd->dirty_cursor);
 		if (r) {
-			dm_array_cursor_end(&cmd->hint_cursor);
+			if (hints_valid)
+				dm_array_cursor_end(&cmd->hint_cursor);
 			dm_array_cursor_end(&cmd->mapping_cursor);
 			return r;
 		}


