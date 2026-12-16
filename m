Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436193;
	b=QCRWiIVONevcvKIBeZVOWHvDdJdbCJ7lQ9SU7v/o5ZuBn9XHJoD5lsPhiraFoPLTjjtz
	 li9rpN+pv5efzGUxm6wGhsbJK3yVA3q60dKhHJ/woYG+bL0WSSMXw3Bj3aZfrnZ8UsIAK
	 z/LA5kPjQPssSFN1N7P6nVjaeAaKQWeDw+PWpiayZO0L6jORBXjru05qNbo1FcVdQDZHI
	 0AayvMxdfxLrA50a69HflD2hUnd3js33iduwHjMSfaMFBc/CCJoikZXhcZXtJW/8vbv63
	 vG9Oe18vjSrBa2y7ewMhK++m882tOkjLmOKthZzESnknwTtMMU+QCtq8+QHQSY2hxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/CmCt9kqRED/R/uKITBNr/kt3wy3C/ctTHD+o4EgWJ0=;
	b=TOCLO9RLi1MhwUI3u43osaQ4lxgxOHojrQEdjfyG5S0BuJfIESR2iRUk5kP9hM5asdIM
	 EB5fh6dP3KOThze+xUXYcuM0OORKFK0o+sSpQUo18MmmcxDjGSWYo2jOSqE99M5Wn7NYw
	 CgfwXLtyK+5xRERy119QYqau0tuVdVDV0FSTMpZCI6MgZFQJ6Rl0rkYWaHePwT8WdoA7D
	 A6mUxKARwNb/u0xBalL9IZ7XRb2FW2kA71ZzGLzHkZNO6ZSs9BiaLJd03uXCfkhHh292e
	 mxdkOo928WzAtczdWJ9FyTSS43fgtilEbBcru1kx7EC+9CAf7XN509JD6qipf8MdbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EppdTvGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9883D606A320;
	Wed, 16 Dec 2026 15:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EppdTvGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A4E1F00936;
	Wed, 16 Dec 2026 15:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436193;
	bh=/CmCt9kqRED/R/uKITBNr/kt3wy3C/ctTHD+o4EgWJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EppdTvGIFCKJbO5/toSuaVSMECLaquMNsnOnSkaEX3njsUks1yQZAWgws7Lcn99GU
	 tH4R43ZmxxP2AgcubMot7LtjKK+7/g1qmdG56xOR1uR2ii5F7sSzBxI5AryTw1WGML
	 fFl3A6It3uGzyHA3prTm7tfXA0ZYBPGBUYCIeacc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0968/1124] wifi: mac80211: parse wrapper TPE elements without an extension offset
Date: Wed, 16 Dec 2026 15:51:49 +0100
Message-ID: <20261216145407.053347553@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit 14ab0b8767778b8f6a277a5f21d1d7a0e5184fe0 upstream.

Commit d160663ca2fa ("wifi: mac80211: fix TPE in channel switch wrapper
parsing") replaced cfg80211_find_ext_elem() with for_each_element_id() for
Transmit Power Envelope elements inside a Channel Switch Wrapper, but kept
the offset that skipped the Extension ID. The parser now drops the first
byte of each element and misreads the rest.

ieee80211_parse_tpe() takes a u8 length, so for a zero-length element
0 - 1 wraps around to 255 and the parser reads past the element. Received
beacons are parsed this way when the BSS table is updated, with or without
a connection, so a frame sent over the air can trigger it.

Pass the element body and length unchanged, as for a top-level Transmit
Power Envelope element.

AI assistance was used.

Fixes: d160663ca2fa ("wifi: mac80211: fix TPE in channel switch wrapper parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261115155000.82185-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/parse.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/net/mac80211/parse.c
+++ b/net/mac80211/parse.c
@@ -691,8 +691,8 @@ _ieee802_11_parse_elems_full(struct ieee
 			for_each_element_id(subelem, WLAN_EID_TX_POWER_ENVELOPE,
 					    pos, elen)
 				ieee80211_parse_tpe(&elems->csa_tpe,
-						    subelem->data + 1,
-						    subelem->datalen - 1);
+						    subelem->data,
+						    subelem->datalen);
 			break;
 		case WLAN_EID_COUNTRY:
 			elems->country_elem = pos;


