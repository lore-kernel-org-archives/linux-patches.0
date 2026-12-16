Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441572;
	b=qWLtgdluQuJfEZAtSQAKlppgW0/rx8UsGkLqWgFYQQl/sOMCf+Jde05XUbKGxfLtq0xu
	 mwJC3f1K5uOkEqGfR8E7M6KpHiNyPLPy5/kUblXveWzipIG9kZuLokothRO+czJcY5we0
	 WYpiXGkV8bQrp2/2BM+rTLe2hupQSee8teq11HPBxK35GvIvjfeslv0fczfQCAKaUmrhP
	 5pAqD30ASJ0jnh6akGsXzvALpl5yC5PeWGroQeQXex7a1qAD57UsI08J9tXDsIX9hhzsc
	 48YKqBmbogRVvoOCgA/m9It7cjLAWDw9qy1pV2H4n+fk42Nb/grk4IpVEP1EH78suLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrJcNl3u9Pqds6xXx67fM/+Y+9CpDnXkprGxG/Gml34=;
	b=2LpSFcTq4GCUOG8UG4pyBXhnjFRjKIIMIGOj+seT1OgqRdyLvu1WkpAGHPaugoPwSs1f
	 S1gwZZLO6hMmZ0kGV0hlYEYNwZyLLrXU4qNz2QkRHnovR76CDISY59RMCzs+oGEY8zi0c
	 003dMWffIuNiEn7OrwMB6el3aavAKZN3wiixQH6BQC2NM4wVTTpWGqfHtBqU65yv0aZgC
	 0RX0+jEaW1W4LiwvstBO+fD7SNwyMX13PsJ4+kwQLFm8o4b3QQacLdqTupWXgrRgJ6RKy
	 rYOaLrRBDMt0J9B1SBuYr9zXMS+SUgHm10ZhkbsXMzn1s3bIBkOc0tiq+aJrt5VwywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MLHHDvCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C2B606A33C;
	Wed, 16 Dec 2026 17:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MLHHDvCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC501F01565;
	Wed, 16 Dec 2026 17:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441571;
	bh=XrJcNl3u9Pqds6xXx67fM/+Y+9CpDnXkprGxG/Gml34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MLHHDvCjideOf9k6D80EWl3CkxlpPkCB2QYZHl8/fghlc7RMHQuWhtTszltAQQq0N
	 6Znk8Qy2jYIQ07UfwfxlZD5t166EPNy1rIS8lAhvs/kX+h/cpTfA/DGN532hvY+13q
	 mZYiwiSjyGWWQcyLcNzmgcoKefIQTL0XrH8eWqd8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.12 425/747] efi/zboot: arm64: Add missing barrier after cache maintenance
Date: Wed, 16 Dec 2026 15:48:15 +0100
Message-ID: <20261216145317.519788261@linuxfoundation.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

commit aa0d120a62da911101a4c2e266bd5adc1368064c upstream.

Prevent the I-cache from fetching stale data by issuing a barrier after
the data cache maintenance completes but before performing the I-cache
maintenance.

Cc: <stable@vger.kernel.org>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/efi/libstub/arm64.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/firmware/efi/libstub/arm64.c
+++ b/drivers/firmware/efi/libstub/arm64.c
@@ -109,6 +109,7 @@ void efi_cache_sync_image(unsigned long
 		} while (size >= lsize);
 	}
 
+	dsb(ish);
 	asm("ic ialluis");
 	dsb(ish);
 	isb();


