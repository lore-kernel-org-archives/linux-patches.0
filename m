Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385533;
	b=fXBd/nLJWOoBZjFDNYYK5U15z4A8RuE3Gai9QEC6B8wtfT91tsOMTk+ezzUlzz0w0Bno
	 U6BOMLrqOAgqhJEOyBv817F92b4ByqMX+23vJftBijipXLWS+swfa21d9i745bhZl3b0C
	 mDZpX4zJD+UBeML/qgm3eaHj7O6mAfDfsPfv5weudRmuRZo2xAVadwikPDTJtP0GZwrPJ
	 sqdaeT+8KyMhbM3a/UHwu1OzWPs57tt7XaVO1yjwnTYzxSoMj1y9ACYpcZ78kY+rJStPe
	 BjMWcZoTNc3ZWQVQRxriJBNDhVkD1Qzm6uCthYCq9eIqNr+FX3uaJ02/Enb8VEJub+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdN/b2mKhtT/eK133XVqEuwBu0gOv2zUKwKGvJBN9Wg=;
	b=DH5RU8wJKyPKE18U8CqNS/2Ep8ShSgyaYzIRblhqCKT44WMTQXiN6/4g+3cLKPBJ/It/
	 piwiSnm3sgsevMlDTRawPLI63paEzgRQ7TZ2QQjgC+7zOzfm68AVryLnHUR42Vq+yd07M
	 T0x+IqP5FCuODjZbU9PTd62Y1T/sGOdPvkRqrxTu5dgPglOHfiBXr85F+OfmlktRaHAWO
	 az54I8o8FpIfbK7Yc3kg9YXiTKneuXoE0h0Gmzl856Ni5ZF5ZC1wRapLsvq3GSMUvJIKS
	 OJBYnxoI3Q0fb6aTJwyMzLy4d7mddwWwKPxxeqWMGL+oGxVcsV4jqtQvmBvIF+GzxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmYEWlMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B48606A322;
	Fri,  4 Dec 2026 11:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmYEWlMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D22A21F000C2;
	Fri,  4 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385533;
	bh=rdN/b2mKhtT/eK133XVqEuwBu0gOv2zUKwKGvJBN9Wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bmYEWlMhDMnzTS7sfOju+dPr/xgn7DpUI/Hyy88xjSXx8wrDXxax5Y7ULohi/UBOg
	 lFaOgqZBSAaur9+ndISCUKOb0D+4bL9T7g2IufWsN1pnkNbb8CLSRXJdu4v2frOViN
	 NfivqMPgD2VwwNpFT+hZGyRXjcy7VVPShxIn76vo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 0550/1167] tpm: eventlog: check the payload size before reading tag events
Date: Fri,  4 Dec 2026 18:59:37 +0900
Message-ID: <20261204100716.382762085@linuxfoundation.org>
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

From: Guanglei Zhu <zhugl3@xiaopeng.com>

commit 0a385f668ba77d29ae167c1668fd452418ebc9d6 upstream.

The EVENT_TAG branch of get_event_name() casts the event payload to
struct tcpa_pc_event and reads from it:

	pc_event = (struct tcpa_pc_event *)event_entry;

	switch (do_endian_conversion(pc_event->event_id)) {
	...
		for (i = 0; i < 20; i++)
			d_len += sprintf(&data[2*i], "%02x",
					pc_event->event_data[i]);

The log iterators only verify that the event header plus the declared
event_size stays within the log buffer; they do not require the
payload of an EVENT_TAG entry to be large enough for the fields the
branch reads. A truncated entry makes the branch read up to 20 bytes
of event_data[] past the end of the entry, and, for the last entry in
the log, past the end of the buffer itself.

The legacy PC Client spec defines the EV_EVENT_TAG payload as a
TCPA_PC_EVENT - event_id, event_size and event-type-specific data -
so a conformant entry carries the 8-byte header and the hash-type
ids carry a full digest. The log itself, however, is an ACPI table
the firmware leaves in memory: the TPM never measures the log, so
the kernel cannot tell a conformant log from a corrupted one. The
iterators already work on that assumption - they stop once the
declared event_size runs past the buffer end - and the readers
should apply the same rule to what they take off the payload.

Skip entries whose payload cannot even hold the event id, and skip
the 20-byte digest dump when the payload cannot hold the full
tcpa_pc_event header plus the digest, so the branch never reads
beyond the entry it is formatting.

Cc: stable@vger.kernel.org
Fixes: 55a82ab3181b ("[PATCH] tpm: add bios measurement log")
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/char/tpm/eventlog/tpm1.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/char/tpm/eventlog/tpm1.c
+++ b/drivers/char/tpm/eventlog/tpm1.c
@@ -178,6 +178,10 @@ static int get_event_name(char *dest, st
 		}
 		break;
 	case EVENT_TAG:
+		if (do_endian_conversion(event->event_size) <
+		    sizeof(pc_event->event_id))
+			break;
+
 		pc_event = (struct tcpa_pc_event *)event_entry;
 
 		/* ToDo Row data -> Base64 */
@@ -203,6 +207,9 @@ static int get_event_name(char *dest, st
 			name = tcpa_pc_event_id_strings[do_endian_conversion
 							(pc_event->event_id)];
 			n_len = strlen(name);
+			if (do_endian_conversion(event->event_size) <
+			    sizeof(struct tcpa_pc_event) + 20)
+				break;
 			for (i = 0; i < 20; i++)
 				d_len += sprintf(&data[2*i], "%02x",
 						pc_event->event_data[i]);


